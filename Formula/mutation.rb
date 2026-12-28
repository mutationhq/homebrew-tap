# typed: strict
# frozen_string_literal: true

# The formula of mutation, written by each release of https://github.com/mutationhq/cli: do not edit it by hand.
class Mutation < Formula
  desc "Review a change by what it reaches: a local code graph of your repository"
  homepage "https://github.com/mutationhq/cli"
  version "0.0.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.7/mutation-0.0.7-macos-arm64.tar.gz"
      sha256 "6745484483fca5e232a19988b2bd0d0412136a33fe84e06b31fc802a38e0268c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.7/mutation-0.0.7-linux-x64.tar.gz"
      sha256 "71af1796babe763ca2c184aad3a2bc66fffcc8ffe3df1139159e8eaf565351c0"
    end
    on_arm do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.7/mutation-0.0.7-linux-arm64.tar.gz"
      sha256 "12db4219bde89d2b1959e42f072049d35ceef0146c8bcbe4c60224ea55661c17"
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
