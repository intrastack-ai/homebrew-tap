class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.53"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.53/download?target=darwin-arm64"
      sha256 "68f2d4c2f2582306b6e9f5e97edaa84c02775c1775194c3d1c444f8b073a8faf"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.53/download?target=darwin-x64"
      sha256 "330092f5cb35a5e1109d4d0127dc4c7f170273cc794079c15bc362a48af6bb74"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.53/download?target=linux-arm64"
      sha256 "2eee4472420cca43e2ea1961817182d6596f0d36fa7c96915bd0990c982b2ffd"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.53/download?target=linux-x64"
      sha256 "a8e019889a5424e372e43bcfaf6203c2b391c3479f10d4619b1dbd2e4ca120cb"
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
