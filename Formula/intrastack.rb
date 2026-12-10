class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.50"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.50/download?target=darwin-arm64"
      sha256 "906ebcf69ec891a1775baa7842a592abfdd1dbf9d4db83d99a1db8a77a4dfd6d"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.50/download?target=darwin-x64"
      sha256 "c54a0929271ecd51e5c04e65bd4b6f1af43ecafed7d57de3091224f988dddde1"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.50/download?target=linux-arm64"
      sha256 "c701fff209148f0e42338d1577f8a16b148d7f19466fad67b5d6b9c35038ca72"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.50/download?target=linux-x64"
      sha256 "28942c8dc4cf786731f6f4bed8c46e38bea9c702ce3455239659d6a9f418245c"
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
