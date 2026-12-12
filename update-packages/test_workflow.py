"""Run the updater against a local Git remote with offline release data."""
import os
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import formula

ROOT = Path(__file__).resolve().parents[1]


class WorkflowTests(unittest.TestCase):
    def git(self, *args):
        return subprocess.check_output(['git', *args], cwd=self.root, text=True).strip()

    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.remote = self.root / 'remote.git'
        self.git('init', '-q', '-b', 'main')
        self.git('config', 'commit.gpgsign', 'false')
        self.git('config', 'user.name', 'Test')
        self.git('config', 'user.email', 'test@example.org')
        self.git('init', '--bare', '-q', '-b', 'main', str(self.remote))
        self.git('remote', 'add', 'origin', str(self.remote))
        for directory in ('Casks', 'Formula'):
            (self.root / directory).mkdir()
            for name in ('example', 'second'):
                (self.root / directory / f'{name}.rb').write_text('# original\n')
        self.git('add', 'Formula', 'Casks')
        self.git('commit', '-qm', 'initial')
        self.git('push', '-q', 'origin', 'main')
        brew = self.root / 'brew'
        brew.write_text("""#!/bin/sh
[ "$1" = livecheck ] || exit 1
echo "$4" >> calls
case "$4" in
  */example) [ -z "$FAIL" ] || { echo 'upstream error'; exit 1; } ;;
esac
echo '[{"version":{"latest":"99.0.0","outdated":true}}]'
""")
        brew.chmod(0o755)
        (self.root / 'update-packages').mkdir()
        (self.root / 'update-packages/formula.py').write_text("""import sys, os
if os.getenv('DOWNLOAD_FAIL'):
    sys.exit(1)
with open(sys.argv[1], 'a') as f:
    f.write('# ' + sys.argv[2] + '\\n')
""")

    def run_updater(self, kind, **extra):
        env = dict(os.environ, PATH=f"{self.root}:{os.environ['PATH']}",
                   TAP_NAME='joynik/tap', GH_TOKEN='test', HOMEBREW_GITHUB_API_TOKEN='test',
                   PACKAGE_KIND=kind, **extra)
        return subprocess.run(['/bin/bash', str(ROOT / 'update-packages/update.sh')],
                              cwd=self.root, env=env, text=True, capture_output=True)

    def remote_git(self, *args):
        return self.git('--git-dir', str(self.remote), *args)

    def test_direct_push_for_both_catalogs(self):
        for kind, directory, skipped in [
            ('cask', 'Casks', ['macbeyond', 'mackeep', 'patchbay']),
            ('formula', 'Formula', ['gitsync', 'kitflow', 'mackeep-cli', 'memok']),
        ]:
            for name in skipped:
                (self.root / directory / f'{name}.rb').touch()
            result = self.run_updater(kind)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertEqual((self.root / 'calls').read_text().splitlines(),
                             ['joynik/tap/example', 'joynik/tap/second'])
            (self.root / 'calls').unlink()
            for name in ('example', 'second'):
                self.assertIn('99.0.0', self.remote_git('show', f'main:{directory}/{name}.rb'))
        self.assertEqual(self.remote_git('branch', '--list'), '* main')
        self.assertEqual(self.remote_git('rev-list', '--count', 'main'), '5')

    def test_changed_recipe_is_preserved(self):
        (self.root / 'Formula/example.rb').write_text('# concurrent change\n')
        self.git('commit', '-qam', 'concurrent')
        self.git('push', '-q', 'origin', 'main')
        self.git('checkout', '-q', '--detach', 'HEAD^')
        result = self.run_updater('formula')
        self.assertEqual(result.returncode, 1)
        self.assertIn('changed on main', result.stdout)
        self.assertEqual(self.remote_git('show', 'main:Formula/example.rb'), '# concurrent change')
        self.assertIn('99.0.0', self.remote_git('show', 'main:Formula/second.rb'))

    def test_push_retries_after_rejection(self):
        hook = self.remote / 'hooks/pre-receive'
        hook.write_text('#!/bin/sh\n[ -f rejected ] || { touch rejected; exit 1; }\n')
        hook.chmod(0o755)
        result = self.run_updater('cask')
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn('Push attempt 1 failed', result.stdout)
        self.assertEqual(self.remote_git('rev-list', '--count', 'main'), '3')

    def test_failed_download_never_publishes(self):
        result = self.run_updater('formula', DOWNLOAD_FAIL='1')
        self.assertEqual(result.returncode, 1)
        self.assertEqual(self.remote_git('rev-list', '--count', 'main'), '1')
        self.assertEqual(self.git('worktree', 'list').count('\n'), 0)

    def test_livecheck_failure_continues(self):
        result = self.run_updater('cask', FAIL='1')
        self.assertEqual(result.returncode, 1)
        self.assertIn('upstream error', result.stdout)
        self.assertIn('99.0.0', self.remote_git('show', 'main:Casks/second.rb'))

    def test_empty_catalog(self):
        for path in (self.root / 'Casks').glob('*.rb'):
            path.unlink()
        self.assertEqual(self.run_updater('cask').returncode, 0)
        self.assertFalse((self.root / 'calls').exists())


class CaskTests(unittest.TestCase):
    def test_cask_templates(self):
        for path in (ROOT / 'Casks').glob('*.rb'):
            source = path.read_text()
            with self.subTest(path=path), patch.object(formula, 'archive_checksums', return_value=['a' * 64]) as fetch:
                output = formula.render(source, '99.0.0')
                self.assertIn('99.0.0', fetch.call_args.args[0][0])
                self.assertIn('version "99.0.0"', output)
                self.assertIn('sha256 "' + 'a' * 64 + '"', output)
                self.assertEqual(output.split('  url ', 1)[1], source.split('  url ', 1)[1])

    def test_multiple_archives_rejected(self):
        source = (ROOT / 'Casks/openbot.rb').read_text()
        with self.assertRaises(ValueError):
            formula.render(source + '  url "https://example.org"\n', '99.0.0')
