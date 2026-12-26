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
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.2/bp_0.3.2_darwin_arm64.tar.gz"
      sha256 "a103045942bb9be8121d7ad8c4a999ef5ee475825c4130c9bbfeb2807294a9cf"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.2/bp_0.3.2_darwin_amd64.tar.gz"
      sha256 "19225a160019e0c97fb0a526c1753efbf3fe16117b320337c87a69d061ecf05d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.2/bp_0.3.2_linux_arm64.tar.gz"
      sha256 "c061c6fff46f64d8a93c270916f87f92c4c7c5a69be88f9fff016ad5190aae40"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.2/bp_0.3.2_linux_amd64.tar.gz"
      sha256 "b074149758b463f42a33564d26e357a17bb08c3ff22b9a27a6b59af4fd354221"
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
