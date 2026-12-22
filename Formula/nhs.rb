class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  url "https://github.com/nhs-rust/nhs-rust/archive/refs/tags/nhs-cli-v0.0.2.tar.gz"
  sha256 "f65659715ddf72885dda492dc7118585974818ed41cb6107ed7c2679f4f2998e"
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
