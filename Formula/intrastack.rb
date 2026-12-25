class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.52"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.52/download?target=darwin-arm64"
      sha256 "1288628731d546050fc0c97dc46a20479ae58714d8986d54d19c7baaa6ef1859"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.52/download?target=darwin-x64"
      sha256 "90a74cc796cfc90abb33cff75ff226c771c5860f3418e4427096732d8259fe5a"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.52/download?target=linux-arm64"
      sha256 "6e2f5df11dfa30618cba520c467add5cffabdd957d6648927bf19c62c2bbbf6c"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.52/download?target=linux-x64"
      sha256 "c67ec901e8d8b06c5d050bba41a0323b5ada06ca03fe06a29f285b50f3953dc1"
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
