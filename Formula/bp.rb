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
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.0/bp_0.3.0_darwin_arm64.tar.gz"
      sha256 "6102abf5a8ed4350753789e858f5bb010ecf4db2b9d591c8b7b9cc3310fb0c79"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.0/bp_0.3.0_darwin_amd64.tar.gz"
      sha256 "b61b229046f0aedeca51d733a4a7554f9adcd262509b471913e010d46f55bd16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.0/bp_0.3.0_linux_arm64.tar.gz"
      sha256 "7cb08b9fddc0696b68e79b553fdc9921f8cfc801a6ae7a99ca34f4f49164c7eb"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.0/bp_0.3.0_linux_amd64.tar.gz"
      sha256 "5084b18fc20c4592d818044256f6e2f6fb63fd98cf6338791171152bc963c359"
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
