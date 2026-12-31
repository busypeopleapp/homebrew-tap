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
      url "https://github.com/busypeopleapp/cli/releases/download/v0.5.0/bp_0.5.0_darwin_arm64.tar.gz"
      sha256 "aecea46493705a77051e4b1f39075aae869f1ee43e31190d03f6ea446f3b4280"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.5.0/bp_0.5.0_darwin_amd64.tar.gz"
      sha256 "67a1202c6379d0aa5aee1b2c0e876b0a9b85c02ecb0d963741ae8d853efd4c72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.5.0/bp_0.5.0_linux_arm64.tar.gz"
      sha256 "d2d8fbbd962d43b88c7ecc076c811879db446a05e521a3a8a04a9d83b531508b"
    end
    on_intel do
      url "https://github.com/busypeopleapp/cli/releases/download/v0.5.0/bp_0.5.0_linux_amd64.tar.gz"
      sha256 "1fc28701edadc4fdea7eb993154ddc55800c3a53f1fb579f86571c708bfe77db"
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
