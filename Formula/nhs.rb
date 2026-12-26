class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]

  bottle do
    root_url "https://github.com/nhs-rust/homebrew-tap/releases/download/nhs-0.2.3"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4ea665fc86410af62570e014aea9159f8db830846ba0e4584a12ee62fc7ba843"
    sha256 cellar: :any_skip_relocation, big_sur:       "4c66b5780e302b0b78a63eb1a624419446ad710422a427819fb9b0d42a30ff46"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bc711b3bdd684eb8fb172b45b78b69c8b2999f9c38f2c7e1203cf309292a01d4"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "02f8b423a042784131c81276b73f5ea8ae12ea41825607b28ba4f6696953b627"
  end

  head do
    url "https://github.com/nhs-rust/nhs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.3/nhs-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "501e35cfc7d5ea3acadea3649dc7ad55afd2b3da419acc4be8649118b1d9f7f9"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.3/nhs-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "a1f9e7a33ce72a8f39c3e01c1c3aaf691031cf5b2dc4c72a314372ebf626ad23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.3/nhs-0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "31aec9744326032fe2e29267f09a88fe86cd665edd1653015cb0d02a7c75ede9"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.3/nhs-0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ddf471eeb6cabb3cb857ef239b32a4ca049f34446d1c799f26324518863c952f"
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
