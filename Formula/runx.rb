# typed: false
# frozen_string_literal: true

class Runx < Formula
  desc "Native governed runtime for agent skills, tools, workflows, and packets."
  homepage "https://runx.ai"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.1/runx-0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "1145785bf31645894b428d0977c76ec35b97abff874f1f387869a27b75607cc4"
    end
    on_intel do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.1/runx-0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "484079560a4736435bb8de10c99e91f18aa796faa5b4f9aec98641e9c09fa0aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.1/runx-0.12.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ecea33e6cbaca1a69124faa127609fbae9be9e21c523438bc30097bb0967ce02"
    end
    on_intel do
      url "https://github.com/runxhq/runx/releases/download/cli-v0.12.1/runx-0.12.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65ab9ec28fe3524ff06b07037d5af367c8b0f68be149e42bd06d61a6440e6bef"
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
