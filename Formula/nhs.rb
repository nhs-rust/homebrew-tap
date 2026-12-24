class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]

  bottle do
    root_url "https://github.com/nhs-rust/homebrew-tap/releases/download/nhs-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0991a93d517e3d23434832411dfc4c8b2e2ad89520ed381f951dc6518843d122"
    sha256 cellar: :any_skip_relocation, big_sur:       "36f0d778e3410c8982a8378556ef2f2a65651f334b7547cf7c31e72c29f50a86"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c290c8bbe8a298ce7df5fec8ed8d571fb765f440a7525b5fd272da1f80ac60d8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ed12f9eb6dc3e446d7caf2d8fd206e744edc92de7d1c382ee67db57caba225b1"
  end

  head do
    url "https://github.com/nhs-rust/nhs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.1.1/nhs-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "0531d5522acc93f295718c70ad205d1cfd11b95d969928e7d2e4c58e28bf7a30"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.1.1/nhs-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "1411e94bde7313e9e1f25e20f364034416850896efa8b1f4f14650536d34385c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.1.1/nhs-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bd6f35b687ecd1dd1c2db79a2b7821ad726639d04728afc8db6ef75eed019f3a"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.1.1/nhs-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ca87ce9801f9ed497daac62191764443c81073331971fe625a74a5d8d36d59e"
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
