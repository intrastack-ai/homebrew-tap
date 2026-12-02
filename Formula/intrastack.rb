class Intrastack < Formula
  desc "Deploy internal apps to Intrastack"
  homepage "https://intrastack.ai"
  version "0.1.47"
  on_macos do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.47/download?target=darwin-arm64"
      sha256 "164a75ae04bfcd32f0b4bbcfbcd7d888a0aadc3da739fe140e780b0bc3efd1fa"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.47/download?target=darwin-x64"
      sha256 "8e71a72aa4743c5805dcbc80725851dad3e09fbb9456a05915b3b914e62f7a9b"
    end
  end
  on_linux do
    on_arm do
      url "https://intrastack.ai/api/cli/releases/0.1.47/download?target=linux-arm64"
      sha256 "ae3456bb2f283047a330c223aeab045ee3fc0c4c6507d0fb089d753792bfc067"
    end
    on_intel do
      url "https://intrastack.ai/api/cli/releases/0.1.47/download?target=linux-x64"
      sha256 "4e4becb5b16c712aa3d42cca4352916c111da140f99ea6a3cf84bfee799f876d"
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
