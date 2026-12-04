# typed: false
# frozen_string_literal: true

class Runx < Formula
  desc "Native governed runtime for agent skills, tools, workflows, and packets."
  homepage "https://runx.ai"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.0/runx-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "68953c83c9c95fa735658610576989d800b3ba0d9163ad7a788285c43b74b9e1"
    end
    on_intel do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.0/runx-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "0d2e8e5909643d71262afbc1a99f9c54b98b6fd18977d53be04585bfe4eb5f25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.0/runx-0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec513e347f513468de3ae07f520eb51cbceba8408e3e9b76dfa10e55b33e3af5"
    end
    on_intel do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.0/runx-0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e2ef4de561ab8e67b8205961ae15cc7baa132b843d19c4b30b88f7680a4513dc"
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
