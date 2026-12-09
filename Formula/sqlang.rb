class Sqlang < Formula
  desc "Query and refactor source code with SQL"
  homepage "https://github.com/vitalics/sqlang"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vitalics/sqlang/releases/download/v0.2.1/sqlang-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "36acab5fa8e0b8b13c644f49de42caf308d56b30823d2a71c7cb8626eadaabe7"
    end

    on_intel do
      url "https://github.com/vitalics/sqlang/releases/download/v0.2.1/sqlang-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "0af14e615efcd6fbcb168d51b668f2c2fffe04be6a38667d23b40291610a1fc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vitalics/sqlang/releases/download/v0.2.1/sqlang-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "213a3abc65b83eea13e299510fdb4b59e256679486a0351a1e0897d37c8cec58"
    end

    on_intel do
      url "https://github.com/vitalics/sqlang/releases/download/v0.2.1/sqlang-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f0936db47b6462593d2dce2bffc46233946da2dc5fe50b93f58b0c89746a387"
    end
  end

  def install
    bin.install "sqlang"
  end

  test do
    assert_match "Usage: sqlang", shell_output("#{bin}/sqlang help")
    assert_match "self-update", shell_output("#{bin}/sqlang self-update --help")
  end
end
