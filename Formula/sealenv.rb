class Sealenv < Formula
  desc "Encrypt .env files and switch profiles"
  homepage "https://github.com/sozenka/sealenv"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/sozenka/sealenv/releases/download/v0.1.0/sealenv-macos-arm64.tar.gz"
      sha256 "5a813fe9034a04411b86dd433e587d0b7a6ef7e5c6190bd5c36b0d84fee903dc"
    end

    on_intel do
      url "https://github.com/sozenka/sealenv/releases/download/v0.1.0/sealenv-macos-x86_64.tar.gz"
      sha256 "b44a3ebc2cdbc68ddd52bb93b3903387d506059793ce614dc73e689589e6ec22"
    end
  end

  def install
    bin.install "sealenv"
  end

  test do
    assert_match "sealenv", shell_output("#{bin}/sealenv --help")
  end
end