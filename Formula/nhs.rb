class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]

  head do
    url "https://github.com/nhs-rust/nhs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.1.0/nhs-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "1397963a3bb54727413b2464c2b91d6fc2889fc1df3c877adc17f24db624ba85"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.1.0/nhs-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "fbac999f8220ac91d61f95b1b9864f4f57c77126a34cd3daee0fd6f486c01010"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.1.0/nhs-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "97565f0e706fdcc5985ea2de43608fd0d281dd665715259ceb2cb4b896bd6873"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.1.0/nhs-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be091f72e591642f55112ca76eaeb05e2cb1df66c6e33c4ff1a302741a1b6a6e"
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
