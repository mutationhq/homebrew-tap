# typed: strict
# frozen_string_literal: true

# The formula of mutation, written by each release of https://github.com/mutationhq/cli: do not edit it by hand.
class Mutation < Formula
  desc "Verify a mutation and query the System State of a repository"
  homepage "https://github.com/mutationhq/cli"
  version "0.0.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.6/mutation-0.0.6-macos-arm64.tar.gz"
      sha256 "79d84301db8aefbfabb44960f7997d303be9d1733a82031f9a9ec81f2f840741"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.6/mutation-0.0.6-linux-x64.tar.gz"
      sha256 "bc1f1bf78b3511d447661dbe832615bc1bc0cdd0d9e66f28c912748a0fe3a6b9"
    end
    on_arm do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.6/mutation-0.0.6-linux-arm64.tar.gz"
      sha256 "6b15eef60bffefe1054261bef3e00bf73d0cbd0ab83de321cecc0491de323b70"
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
