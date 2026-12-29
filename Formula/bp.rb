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
      url "https://github.com/busypeopleapp/cli/releases/download/v0.4.0/bp_0.4.0_darwin_arm64.tar.gz"
      sha256 "916e329dadc858507aa1a26acd20924e8cf7d4e1b998d8fbe73a448dbf22f5c5"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.4.0/bp_0.4.0_darwin_amd64.tar.gz"
      sha256 "e0f38d828a7883df7e635ab44ce9039e7c0406f09c1bc72539253b27b6a2b7a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.4.0/bp_0.4.0_linux_arm64.tar.gz"
      sha256 "4847646f81d72ab5bddb37ccd65063ab09149090ff5d83b66d59ee63a2839715"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.4.0/bp_0.4.0_linux_amd64.tar.gz"
      sha256 "70cf30daad8adbbe5507cb6e406af2a6fb5c40c0424e206b3aabc1e2d0cc9843"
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
