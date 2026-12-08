class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.48"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.48/download?target=darwin-arm64"
      sha256 "e01b398c39be4c5eeb42e99d2c993538fc0772a42c8c71e1bd51c1a4b121bdab"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.48/download?target=darwin-x64"
      sha256 "730fbae9ac1ca66f6627692d7a39e1e097c8d3b954a33de4dfa7b1580316eafa"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.48/download?target=linux-arm64"
      sha256 "96fa0f05e0a2252a87bbd16e65a62a4c656ef1ff7f0d8e433b6f3781d1af6537"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.48/download?target=linux-x64"
      sha256 "92f8fa66c3f85d1726fc543b6c4e81cc02ab419904b3a51f2af2d46ca66fd392"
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
