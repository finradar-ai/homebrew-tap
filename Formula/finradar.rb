# typed: false
# frozen_string_literal: true

# Auto-patched by the finradar-cli release CI (cli-release.yml) on every cli-v* tag:
# the `version` line and both sha256 values are replaced with the released artifacts.
# Keep column-0 indentation so `brew audit --strict` passes.
class Finradar < Formula
  desc "FinRadar CLI — query SEC filings and insider data from the terminal"
  homepage "https://github.com/finradar-ai/cli"
  version "0.1.2"
  license "MIT"

  on_macos do
    url "https://github.com/finradar-ai/cli/releases/download/cli-v#{version}/finradar-macos"
    sha256 "5bd64ca8e8c29b59d425a5739b48f91e07cf823e34a0e4c9a2ad4ce94d6f5578"
  end

  on_linux do
    url "https://github.com/finradar-ai/cli/releases/download/cli-v#{version}/finradar-linux"
    sha256 "e05290e877712da016b59362596699a56fc89c6bca22b558f54f52fb2fbcca30"
  end

  def install
    bin.install Dir["finradar-*"].first => "finradar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/finradar --version")
  end
end
