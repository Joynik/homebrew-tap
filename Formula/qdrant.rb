class Qdrant < Formula
  desc "Vector search engine and database for AI applications"
  homepage "https://qdrant.tech"
  license "Apache-2.0"
  version "1.20.4"

  on_macos do
    on_arm do
      url "https://github.com/qdrant/qdrant/releases/download/v#{version}/qdrant-aarch64-apple-darwin.tar.gz"
      sha256 "35dd9ce3b22d4f5b6404997032b7fae0fc20fcce522d81ecaafb9a084658bea8" # arm
    end
    on_intel do
      url "https://github.com/qdrant/qdrant/releases/download/v#{version}/qdrant-x86_64-apple-darwin.tar.gz"
      sha256 "aadf33e2cb28228196b7137d780a82d70171c509f9a28e9181da03aea8556be3" # intel
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qdrant/qdrant/releases/download/v#{version}/qdrant-aarch64-unknown-linux-musl.tar.gz"
      sha256 "71d8fd04eba1f55410dd2a2445f68a52c65af2df50869c009d61d08c436d92ae"
    end
    on_intel do
      url "https://github.com/qdrant/qdrant/releases/download/v#{version}/qdrant-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fedecfafd69993441912f779323b8a016145c05ec00feafc13ca71984c09fe38"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "qdrant"
  end

  def post_install
    (var/"qdrant").mkpath
  end

  service do
    run [opt_bin/"qdrant"]
    working_dir var/"qdrant"
    environment_variables QDRANT__SERVICE__HOST: "127.0.0.1"
    keep_alive true
    log_path var/"log/qdrant.log"
    error_log_path var/"log/qdrant.log"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/qdrant --help")
  end
end
