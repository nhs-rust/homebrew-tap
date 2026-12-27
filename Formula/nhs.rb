class Nhs < Formula
  desc "Command-line interface for NHS England data"
  homepage "https://nhs-rust.github.io/"
  license any_of: ["MIT", "Apache-2.0", "GPL-2.0-only", "GPL-3.0-only", "BSD-3-Clause"]

  bottle do
    root_url "https://github.com/nhs-rust/homebrew-tap/releases/download/nhs-0.2.4"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e20e50ea3ba275832f8060723a9ad0f50f7a8d4a50701fc82a88d9c60b85cfd6"
    sha256 cellar: :any_skip_relocation, big_sur:       "ac72012ca1d680926ca49803ab767050554ea15a24e5da165c6fc1f46a7a396f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "b51fb3ffa28087e5e67fe365f04783fc27bbfbce35882007fcbffb19bd2b9490"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d457e44c66a67f30b8d894771776d33c6129c1f2b8133c4bd1ba96dc7217e8d9"
  end

  head do
    url "https://github.com/nhs-rust/nhs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.4/nhs-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "eb730f31bac3dedaa4207ae0ec4d9d6158b12656e910d4e9cc66a85f6bd17ded"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.4/nhs-0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "3149078e4cb94726037338b2271f99e2b006d0d09b2bffdaf19b4392b5891880"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.4/nhs-0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0968cf936916322616fb6ba0ae37ba785728df2e96f76d848baae32725cf047e"
    end
    on_intel do
      url "https://github.com/nhs-rust/nhs-rust/releases/download/nhs-cli-v0.2.4/nhs-0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f0b28f79662a06198972ccc9492705ad6c1e7e211c5dacf4165a3f61a5760eb6"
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
