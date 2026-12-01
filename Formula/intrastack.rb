class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.46"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.46/download?target=darwin-arm64"
      sha256 "293dd33c3e0d34e4c2c75823556353c327002cf87716de443243f57c55262842"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.46/download?target=darwin-x64"
      sha256 "03d86a94ae97f87613cacd5301ccd2c42b9b695924a833025be06d8e18075725"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.46/download?target=linux-arm64"
      sha256 "6206f02ba2f62cfc14310d67a4c32e59c8cb36596356c36956978bc866442f58"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.46/download?target=linux-x64"
      sha256 "24927c6dc91f05c77b07d018bee191a0c1f91df4a39e2a9c9fccbc7d4714561c"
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
