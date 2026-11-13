# typed: false
# frozen_string_literal: true

# Auto-patched by the finradar-cli release CI (cli-release.yml) on every cli-v* tag:
# the `version` line and both sha256 values are replaced with the released artifacts.
# Keep column-0 indentation so `brew audit --strict` passes.
class Finradar < Formula
  desc "FinRadar CLI — query SEC filings and insider data from the terminal"
  homepage "https://github.com/finradar-ai/cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/finradar-ai/cli/releases/download/cli-v#{version}/finradar-macos"
    sha256 "369d7b3821f88da1533f964026e1bb6272195ee80d262e0e8ab35cf63afa5b99"
  end

  on_linux do
    url "https://github.com/finradar-ai/cli/releases/download/cli-v#{version}/finradar-linux"
    sha256 "8265512e11293ac471a66e5924f33fa1d1a61d43b3a5de49a411cc34dac6be41"
  end

  def install
    bin.install Dir["finradar-*"].first => "finradar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/finradar --version")
  end
end
