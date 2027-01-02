# scripts/update.sh changes the version and the checksums at each release.
class Bp < Formula
  desc "Command-line app for BusyPeople: tasks, documents, chats and calendars"
  homepage "https://github.com/busypeopleapp/cli"
  license "MIT"

  livecheck do
    skip "Updated by the tap's own workflow"
  end

  on_macos do
    on_arm do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.6.0/bp_0.6.0_darwin_arm64.tar.gz"
      sha256 "7e99bb110331eb18fe2786baf486c0f1994a65eeb6426f95741e322b8ab095fb"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.6.0/bp_0.6.0_darwin_amd64.tar.gz"
      sha256 "42c27a837909e85b3ae180c920e657e92e97546c81d27dec745e0deb1118435c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.6.0/bp_0.6.0_linux_arm64.tar.gz"
      sha256 "333c891624ca143d64d4820f927f973fdc1ed35bf213bf9be04884a7538258bb"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.6.0/bp_0.6.0_linux_amd64.tar.gz"
      sha256 "af5924de0b24a269ae54977863337540fe144f42cc70e17d2036e9b3becfd790"
    end
  end

  def install
    bin.install "bp"
    man1.install Dir["man/*.1.gz"]
    bash_completion.install "completions/bp.bash" => "bp"
    zsh_completion.install "completions/bp.zsh" => "_bp"
    fish_completion.install "completions/bp.fish"
    doc.install "third_party_licenses"
  end

  test do
    assert_match "Version: v#{version}", shell_output("#{bin}/bp version")
  end
end
