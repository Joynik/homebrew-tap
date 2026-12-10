"""Shared release preflight, digest checks without network."""
import hashlib
import io
import json
import unittest
from email.message import Message
from pathlib import Path
from unittest.mock import patch

import formula
from fixtures import ARCHIVE_FORMULA

ROOT = Path(__file__).resolve().parents[1]


class Response(io.BytesIO):
    def __init__(self, url, data, content_type='application/octet-stream'):
        super().__init__(data)
        self.url = url
        self.headers = Message()
        self.headers['Content-Type'] = content_type
        self.headers['Content-Length'] = str(len(data))

    def geturl(self):
        return self.url


class ArtifactTests(unittest.TestCase):
    def fixture(self, source=ARCHIVE_FORMULA):
        version = '99.0.0'
        old = formula.VERSION.search(source)[1]
        urls = [p['url'].replace(old, version).replace('#{version}', version)
                for p in formula.PAIR.finditer(source.partition('  def install\n')[0])]
        data = b'archive bytes'
        assets = [{'name': url.rsplit('/', 1)[1], 'state': 'uploaded',
                   'browser_download_url': url,
                   'digest': 'sha256:' + hashlib.sha256(data).hexdigest()}
                  for url in urls if '/releases/download/' in url]
        tag = assets[0]['browser_download_url'].split('/download/')[1].split('/')[0] if assets else None
        release = dict(tag_name=tag, draft=False, prerelease=False, assets=assets)
        def download(url):
            return json.dumps(release).encode()
        return source, urls, data, release, download

    def run_render(self, source):
        source, urls, data, release, download = self.fixture(source)
        with patch.object(formula, 'download', side_effect=download), patch.object(
            formula, 'urlopen', side_effect=lambda req, **kw: Response(req.full_url, data)
        ):
            return formula.render(source, '99.0.0')

    def test_real_download_path_updates_all_platforms(self):
        for path in sorted((ROOT / 'Formula').glob('*.rb')):
            name = path.stem
            with self.subTest(name=name):
                result = self.run_render(path.read_text())
                self.assertIn('version "99.0.0"', result)
                original = (ROOT / 'Formula' / f'{name}.rb').read_text()
                self.assertEqual(original.split('  def install\n')[1], result.split('  def install\n')[1])

    def test_missing_platform_prevents_all_downloads(self):
        source, urls, data, release, download = self.fixture()
        release['assets'].pop()
        with patch.object(formula, 'download', side_effect=download), patch.object(formula, 'checksum') as fetch:
            with self.assertRaisesRegex(ValueError, 'artifact is missing'):
                formula.render(source, '99.0.0')
            fetch.assert_not_called()

    def test_release_metadata_is_requested_once_for_all_platforms(self):
        source, urls, data, release, download = self.fixture()
        with patch.object(formula, 'download', side_effect=download) as metadata, patch.object(formula, 'checksum', return_value='a' * 64):
            formula.render(source, '99.0.0')
            self.assertEqual(metadata.call_count, 1)

    def test_prerelease_is_rejected(self):
        source, urls, data, release, download = self.fixture()
        release['prerelease'] = True
        with patch.object(formula, 'download', side_effect=download), self.assertRaisesRegex(ValueError, 'stable published'):
            formula.render(source, '99.0.0')

    def test_digest_mismatch_is_rejected(self):
        with patch.object(formula, 'urlopen', return_value=Response('https://example.org/archive', b'archive')):
            with self.assertRaisesRegex(ValueError, 'digest mismatch'):
                formula.checksum('https://example.org/archive', 'sha256:' + '0' * 64)

    def test_empty_html_and_truncated_downloads_are_rejected(self):
        for data, content_type, length in [(b'', 'application/octet-stream', 0),
                                            (b'<html>', 'text/html', 6),
                                            (b'archive', 'application/octet-stream', 999)]:
            response = Response('https://example.org/archive', data, content_type)
            response.headers.replace_header('Content-Length', str(length))
            with self.subTest(data=data), patch.object(formula, 'urlopen', return_value=response), self.assertRaises(ValueError):
                formula.checksum('https://example.org/archive')

    def test_token_is_only_sent_to_github_api(self):
        with patch.dict('os.environ', HOMEBREW_GITHUB_API_TOKEN='secret'):
            for url in ['https://github.com/owner/repo/releases/download/v1/a', 'https://raw.githubusercontent.com/owner/repo/v1/file']:
                self.assertIsNone(formula.request(url).get_header('Authorization'))
            self.assertEqual(formula.request('https://api.github.com/repos/owner/repo').get_header('Authorization'), 'Bearer secret')

if __name__ == '__main__':
    unittest.main()
