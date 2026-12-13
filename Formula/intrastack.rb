class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.51"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.51/download?target=darwin-arm64"
      sha256 "4383b14874e81ffd0b6bc4125825aadbebbf15d5e69c04dc3feeb82435f326d8"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.51/download?target=darwin-x64"
      sha256 "ebbdee768137897d4f4171419bcfaa6a75d8bfdf41637dc1a204709c8bac50d5"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.51/download?target=linux-arm64"
      sha256 "355f5525396715a1a31b3f2f747d250b5206f41dc2214737e25a749e48d03ede"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.51/download?target=linux-x64"
      sha256 "0e1bd20886f5c18440d741ae7f2946fca8f0920f76e626fa88784ff69cbcaa8e"
    end
  end

  def install
    libexec.install "intrastack", "workerd", "package"
    (libexec/"install-method").write "homebrew\n"
    bin.install_symlink libexec/"intrastack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/intrastack --version")
  end
end
