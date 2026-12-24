class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]

  bottle do
    root_url "https://github.com/nhs-rust/homebrew-tap/releases/download/nhs-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5afc199de1e68d1aab8d473eec7a67ae9d07d0ab50511630f835e1d609a92400"
    sha256 cellar: :any_skip_relocation, big_sur:       "3bf4cf638974d3ba3f099f878b121268ff3514eebe285c8d837f6430faa4a576"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "38b4ad9a0118291b81eae213086cbe5df79badbebedf8dd395669f2f4fe5ec03"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "85a97fcc1337d91119e23ead59454c7652742543ae1f2897ca54a3c45ba1eec8"
  end

  head do
    url "https://github.com/nhs-rust/nhs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.0/nhs-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce261bcd69f1d0d4fb763c3ab11618e6857dd2f169dbe3665fa5cb4c4685e7cd"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.0/nhs-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7f83dd089cac5d29ebaa31a848d9768662c18823f2b319ef4ef17b6155c2d8a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.0/nhs-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ede811094883edf76336de2525fe90c47b3c3db405a613dd377d02cebd76af01"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.0/nhs-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da75ae19ef54038dc1a88f299523c3936ab922a3021bfc7a11f8beca9b626f1a"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "nhs-cli")
    else
      bin.install "nhs"
    end
  end

  test do
    assert_match "EXAMPLE", shell_output("#{bin}/nhs fake")
    assert_match(/^999\d{7}$/, shell_output("#{bin}/nhs fake nhs-number -n 1"))
  end
end
