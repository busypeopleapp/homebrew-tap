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
      url "https://github.com/busypeopleapp/cli/releases/download/v0.2.0/bp_0.2.0_darwin_arm64.tar.gz"
      sha256 "e2c0ca356991bebc0797d36466180b82be0c0751216b0e55e913eba3ed989301"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.2.0/bp_0.2.0_darwin_amd64.tar.gz"
      sha256 "bd8ac09e6ba62753de3b9e8077f205d7a17e7b28077ec013904b03c79eb3dd48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.2.0/bp_0.2.0_linux_arm64.tar.gz"
      sha256 "4b95d554d3d3602d888a62bc0e9db002d72ec8623af0fdfa41f91a19183c34b8"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.2.0/bp_0.2.0_linux_amd64.tar.gz"
      sha256 "c97f3e2d7dbc528b383b32730697e81ceb5d5c1b6c45b5596e73e6b9d827bee2"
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
