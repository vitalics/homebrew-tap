class Sqlang < Formula
  desc "Query and refactor source code with SQL"
  homepage "https://github.com/vitalics/sqlang"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vitalics/sqlang/releases/download/v0.2.0/sqlang-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "0a15275dc8c241979e84e1ee01eaf4fae969a0c3955e15dd5ba86f9a839d7df0"
    end

    on_intel do
      url "https://github.com/vitalics/sqlang/releases/download/v0.2.0/sqlang-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b36da476e691d33951c3b5b83588e606e2e702f29a4afcd02b9765e54e7b1e0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vitalics/sqlang/releases/download/v0.2.0/sqlang-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "122804a55154d5f635f4adc0ae089517d1db41e4a59b57159151a7d363ff9b09"
    end

    on_intel do
      url "https://github.com/vitalics/sqlang/releases/download/v0.2.0/sqlang-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b41cad272355439f33f2bb18a44a09da80d6157cc340b236026a3f23f7fb1324"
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
