# typed: false
# frozen_string_literal: true

class Runx < Formula
  desc "Native governed runtime for agent skills, tools, workflows, and packets."
  homepage "https://runx.ai"
  version "0.12.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.2/runx-0.12.2-aarch64-apple-darwin.tar.gz"
      sha256 "9cb4817cb79f35f9f4be2d7380fb9b79e538129e83ab8f11c7ebaf5d37a6d655"
    end
    on_intel do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.2/runx-0.12.2-x86_64-apple-darwin.tar.gz"
      sha256 "3035a443c8d04f4435d7a2cb2b19d456e80364d35a5b75b31cd78c73fd31e7a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.2/runx-0.12.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9e11ef9180d4a2f37d7d70fa6c284ae4a83b51a0cd3b02650b8434a0b3f997c1"
    end
    on_intel do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.2/runx-0.12.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac3f61485b4fba0cc7f82cc5664f7123acf7ec381ad70d6546678514ed94766b"
    end
  end

  def install
    bin.install Dir["*/runx"].first => "runx"
    bin.install Dir["*/runx-js-worker"].first => "runx-js-worker"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runx --version")
  end
end
