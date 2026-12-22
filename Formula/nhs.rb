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
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.0.2/nhs-0.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "42bb06e9acce6eb2a3404672b73c781a2101ac7dcfba3ba56c0980b5b765d438"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.0.2/nhs-0.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "aad4011ffbdca9e8ab9cc9fa524824c8405cc358ad9729c65870ce4736ac8c35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.0.2/nhs-0.0.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3f84e80e45b2b97b0ab4bcb41ca1e4d98330b6d579e9606e74947ccd1274c7c5"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.0.2/nhs-0.0.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6544c526d6eff010e2b225fbb169bf9a9b02e827acb5e2ff01bf77529be61933"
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
