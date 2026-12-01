# typed: strict
# frozen_string_literal: true

# The formula of mutation, written by each release of https://github.com/mutationhq/cli: do not edit it by hand.
class Mutation < Formula
  desc "Verify a mutation and query the System State of a repository"
  homepage "https://github.com/mutationhq/cli"
  version "0.0.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.5/mutation-0.0.5-macos-arm64.tar.gz"
      sha256 "34353f347c839e449d17c2772c72cce35d530fcee1b526811ed974a837102a11"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.5/mutation-0.0.5-linux-x64.tar.gz"
      sha256 "bb6d388bed7915756381798562c87c401c19da24174800830c9b63952feb834a"
    end
    on_arm do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.5/mutation-0.0.5-linux-arm64.tar.gz"
      sha256 "3b1245cefc6f4ff67bc4afe34c288a46e34209bcc24729e425caa78bb0a820f0"
    end
  end

  def install
    bin.install "mutation"
    bin.install_symlink "mutation" => "mut"
    prefix.install "LICENSE-BINARY", "LICENSE", "THIRD-PARTY-NOTICES"
  end

  test do
    assert_match "mutation #{version}", shell_output("#{bin}/mutation --version --format text")
    assert_match "mutation #{version}", shell_output("#{bin}/mut --version --format text")
  end
end
