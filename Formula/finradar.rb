# typed: false
# frozen_string_literal: true

# Auto-patched by the finradar-cli release CI (cli-release.yml) on every cli-v* tag:
# the `version` line and both sha256 values are replaced with the released artifacts.
# Keep column-0 indentation so `brew audit --strict` passes.
class Finradar < Formula
  desc "FinRadar CLI — query SEC filings and insider data from the terminal"
  homepage "https://github.com/finradar-ai/cli"
  version "0.1.4"
  license "MIT"

  on_macos do
    url "https://github.com/finradar-ai/cli/releases/download/cli-v#{version}/finradar-macos"
    sha256 "c74a07fe3f996a00102bc796a91806aed05e6eb09a116c426ed04ddf1144309b"
  end

  on_linux do
    url "https://github.com/finradar-ai/cli/releases/download/cli-v#{version}/finradar-linux"
    sha256 "40b81e7bc41d7b0f854743042a1c2a6453e9016326ab661b48a13caea676b6d8"
  end

  def install
    bin.install Dir["finradar-*"].first => "finradar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/finradar --version")
  end
end
