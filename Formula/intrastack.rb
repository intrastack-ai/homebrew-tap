class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.49"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.49/download?target=darwin-arm64"
      sha256 "97242662c7c6da1223b0ef048098cdcbda5b0c08fe3886bc5e9a6605f4e3e0ab"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.49/download?target=darwin-x64"
      sha256 "3daaa16cd0a35731cc893e1ca557400c8380c40e6e34d0486ad9af31b136c751"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.49/download?target=linux-arm64"
      sha256 "6370f278f6909c341cd2c23ec925336019ebe6d5f2ad12c1bb743e8d3cc5c607"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.49/download?target=linux-x64"
      sha256 "55d177ef570ed07894b81a013e0362aeab803726baa494041e525372942ead65"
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
