# typed: strict
# frozen_string_literal: true

# The formula of mutation, written by each release of https://github.com/mutationhq/cli: do not edit it by hand.
class Mutation < Formula
  desc "Verify a mutation and query the System State of a repository"
  homepage "https://github.com/mutationhq/cli"
  version "0.0.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.3/mutation-0.0.3-macos-arm64.tar.gz"
      sha256 "0db575017d90e46105264c8e9801083bfecc9768176a75559f20586d4b9849e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.3/mutation-0.0.3-linux-x64.tar.gz"
      sha256 "e1733df2dc12e19be7ebc8930a08f304341831c85c31d5ee84087864f62d99ab"
    end
    on_arm do
      url "https://github.com/mutationhq/cli/releases/download/v0.0.3/mutation-0.0.3-linux-arm64.tar.gz"
      sha256 "670476a1120d17502168a006f6c8cf7308037ba275871c27835d9b6155f5cd30"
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
