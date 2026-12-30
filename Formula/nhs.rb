class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]

  bottle do
    root_url "https://github.com/nhs-rust/homebrew-tap/releases/download/nhs-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "bff4ace89e1e7db3fcd154bac1aeead01bef5fc52f8244c18e982b0cc84af8a3"
    sha256 cellar: :any_skip_relocation, big_sur:       "9d7db62baac3e2006b95da76b348c7517dd8cf924944fdc94d4c493152f809b3"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "549b9e1e2112216c144f3d45ee9904d2633954ea8e546c39838f07d00efc5597"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "527894b8c93c18aba8a552fae563eb8b6e3cb49d3bad35d960fdb2c9b53735b3"
  end

  head do
    url "https://github.com/nhs-rust/nhs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.3.0/nhs-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "a649e7c86f4cdac6a099636c5db0d71639cf7931636e84ca34ee413d758e8ac3"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.3.0/nhs-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "e620641e0d380e0d13110e1c7ae63c82a5ace38a47ebab75657cbf252efd6110"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.3.0/nhs-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "869f7568fe11862e8ff4fc350a7262e6befb3d61f14fb31707c8fd655532e726"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.3.0/nhs-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b40cc4a4d9ca6ea7674e6eb244526e2cd30df5429c9c17ae914132ee27097eaf"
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
    assert_match(/^999\d{7}$/, shell_output("#{bin}/nhs fake nhs-numbers -n 1"))
  end
end
