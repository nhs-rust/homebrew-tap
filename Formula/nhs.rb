class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]

  bottle do
    root_url "https://github.com/nhs-rust/homebrew-tap/releases/download/nhs-0.2.6"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "19ce7d1bb5b88c6fd1177effef3f238ebe464728fbd71986e66d226cf0b31fcf"
    sha256 cellar: :any_skip_relocation, big_sur:       "c2e0491d3a6d6f71fb7cf5f4ba8b65eecd522845a5875cfac98996c87e89edb4"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1794699729f3734b21d1ba4bf6d5e5372e2bc431f288bcbefd321369929b321b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "133dcf4061afdd7fa21e38f6d05c8d7eae03d36ffd0e93aececd1ada421d67d6"
  end

  head do
    url "https://github.com/nhs-rust/nhs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.6/nhs-0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "8d8dc293f00d4cf15cc1aae29f0e7481e537a97d5c560d62e9d6946c2777ca48"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.6/nhs-0.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "cc7b7a1924a8c84b72eed1c6a30a14f90d5300d2b9eddf852f0970031c209fca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.6/nhs-0.2.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa8181ca9c194e039bd2306aa5205da9add8256a9a9af3c6a541db2a6b7e479e"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.6/nhs-0.2.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d577cea72cc94eb36e18fff2106131d078a264d12acec507fc9ab62f5cd70d75"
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
