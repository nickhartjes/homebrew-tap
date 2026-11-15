# typed: false
# frozen_string_literal: true

class Lazyjust < Formula
  desc "Lazy TUI for just — browse, search, and run recipes without memorizing commands"
  homepage "https://github.com/nickhartjes/lazyjust"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/nickhartjes/lazyjust/releases/download/v0.2.7/lazyjust-v0.2.7-x86_64-apple-darwin.tar.gz"
      sha256 "965b84b55ab66fb639b75c6b15d7351521159534d2d8ecec61550b78a51d1273"
    end
    on_arm do
      url "https://github.com/nickhartjes/lazyjust/releases/download/v0.2.7/lazyjust-v0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "0bbe9f82d061906458b4c3a5732e1500cac6204d8b2bc2d1496ba3cb156e1e75"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nickhartjes/lazyjust/releases/download/v0.2.7/lazyjust-v0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb28f673e81e4d5042f80d7abd2f6a03aee8c0ecd8f52c49bc7df5fa957e6247"
    end
    on_arm do
      url "https://github.com/nickhartjes/lazyjust/releases/download/v0.2.7/lazyjust-v0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "856a72d046ceb2420849d0a259e123cb75aa16ffbeba2771ec22418e2c959d71"
    end
  end

  def install
    bin.install "lazyjust"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazyjust --version")
  end
end
