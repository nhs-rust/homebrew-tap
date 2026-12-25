class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]

  bottle do
    root_url "https://github.com/nhs-rust/homebrew-tap/releases/download/nhs-0.2.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "ebe005450bf28bc0f3b0b0c2ef0f768f140d5f4ea7882eabcc866b30c4f447ce"
    sha256 cellar: :any_skip_relocation, big_sur:       "3b19f28c7f404e1417d23ce76ae8e6c8baca9263f7b796ffe5fd168a53a864f0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "fc2ee66a60b021190e24c6c1ae49e6c4ef4d0875ad135dfc5cd2d45cf2c0708f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "24ac04e9f6a74dda8cfd89483d25ef9371fb9205be8cb463067ca18e7091a560"
  end

  head do
    url "https://github.com/nhs-rust/nhs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.2/nhs-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "5d37aadc58a578c0586403130cd3ee9b3a29359c23ba21c84f5099647789d21c"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.2/nhs-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "27627bf91777a0f8b70d38547d8f501e99b41b8c4f571b5a3d00f9835554d6f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.2/nhs-0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e61f96f30fa3a96418d8f65746539549281b8b00408a28553fcdb1acdc220e96"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.2/nhs-0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6923618acf04fcac9d22655291a7aa98fcb87c2e66dcf074476b14e51e137e17"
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
