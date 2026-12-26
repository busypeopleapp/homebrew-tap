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
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.1/bp_0.3.1_darwin_arm64.tar.gz"
      sha256 "3831d262773978b6d67eedc317966e2a0ea4acfa411acdce7b4fda6788c103cd"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.1/bp_0.3.1_darwin_amd64.tar.gz"
      sha256 "ee90b1de569b1ca2b5be977ffdcbdc85126d666f8d9a94a200857887cff43a2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.1/bp_0.3.1_linux_arm64.tar.gz"
      sha256 "54df7bac38a48f04a12a6846d542a0ef57bbefd5dafc2912dd38f70b88e8b837"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.3.1/bp_0.3.1_linux_amd64.tar.gz"
      sha256 "ed49b63ce831764e0532824cd4f470d4ef7e21f0a73fab026506abff588d9c39"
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
