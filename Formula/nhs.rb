class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  url "https://github.com/nhs-rust/nhs-rust/archive/refs/tags/nhs-cli-v0.0.1.tar.gz"
  version "0.0.1"
  sha256 "eea97031c6cc63b0b2534bd100438abae79e785ad5b2d8b00f169557625ba368"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]
  head "https://github.com/nhs-rust/nhs-rust.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "nhs-cli")
  end

  test do
    assert_match "EXAMPLE", shell_output("#{bin}/nhs fake")
    assert_match(/^999\d{7}$/, shell_output("#{bin}/nhs fake nhs-number -n 1"))
  end
end