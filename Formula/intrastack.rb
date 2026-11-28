class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.45"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.45/download?target=darwin-arm64"
      sha256 "55d74360d5b0b711f5c758ee68b4cc11a8fef92a92504fee0199eb160e7fe5a0"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.45/download?target=darwin-x64"
      sha256 "32af3d7c3258b54a6f85468011994b0704394f8f083bdea862fc72efd9b7af31"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.45/download?target=linux-arm64"
      sha256 "cd177f68614f03403ba621a02c7cbb410e85ccb6e8484a7c3cc6450ce627cd17"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.45/download?target=linux-x64"
      sha256 "348561ccd1369ad4c832583d31491c99cf6f34333e4c14175819e8b7e21ceb8d"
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
