# Documentation: https://www.rubydoc.info/github/Homebrew/brew/master/Formula

class GitlabCiVerify < Formula
    desc "Validate and lint your gitlab ci files using ShellCheck, the Gitlab API, curated checks or even build your own checks."
    version "3.0.2"

    on_macos do
      on_intel do
        url "https://github.com/timo-reymann/gitlab-ci-verify/releases/download/v3.0.2/gitlab-ci-verify_darwin-amd64"
        sha256 "981daa6b91a3f8925716dbf33d048147f125c562acbb2b80a06847456b4c4c70"
      end
      on_arm do
        url "https://github.com/timo-reymann/gitlab-ci-verify/releases/download/v3.0.2/gitlab-ci-verify_darwin-arm64"
        sha256 "6405a0bacf704761e7b43fac6ca3f0346f0e1b8ba29e3d942fff2a552417b3de"
      end
    end

    def install
        if Hardware::CPU.arm?
            bin.install "gitlab-ci-verify_darwin-arm64" => "gitlab-ci-verify"
        else
            bin.install "gitlab-ci-verify_darwin-amd64" => "gitlab-ci-verify"
        end
    end

    test do
      system "false"
    end
  end
