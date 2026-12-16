# typed: false
# frozen_string_literal: true

# Homebrew formula for git-tmexclude.
#
# Each release is a `vX.Y.Z` tag in the git-tmexclude repository; this file names the tag's
# source archive and its sha256, updated by hand.
#
#   brew install tnayuki/git-tmexclude/git-tmexclude
class GitTmexclude < Formula
  desc "Keep what git ignores out of Time Machine, but back up the files that matter"
  homepage "https://github.com/tnayuki/git-tmexclude"
  url "https://github.com/tnayuki/git-tmexclude/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f80a4cd18ae85b9a87e9ba4b1a20856ac669cd7dc07f3e316eb9e3e61c1986ba"
  license "MIT"

  # Time Machine and the exclusion attribute are macOS's. The script runs on the Xcode Command
  # Line Tools' /usr/bin/python3 — the same tools that provide git — so it depends on nothing here.
  # The hook needs git 2.54 or later (hooks written in git config); --install checks and refuses
  # on an older git.
  depends_on :macos

  def install
    bin.install "git-tmexclude.py" => "git-tmexclude"
  end

  def caveats
    <<~EOS
      Nothing is protected until you say so. Before excluding anything, write what must stay
      backed up as tmexclude.keep in ~/.gitconfig (see the README for a starting point), then:

        git tmexclude --all -n     # read what would be excluded under ~/Developer
        git tmexclude --install    # from now on, after every commit, checkout, merge and rewrite
        git tmexclude --all        # once, for the repositories you already have

      --all looks under ~/Developer unless you give it a directory (git tmexclude --all DIR).
      The hook is global: once installed, it runs in every repository, wherever it is.
      It needs git 2.54 or later (git --version); --install refuses on an older git.
    EOS
  end

  test do
    system "git", "init", "-q", testpath/"r"
    (testpath/"r/.gitignore").write("build/\n.env\n")
    (testpath/"r/build").mkpath
    (testpath/"r/.env").write("")
    system "git", "-C", testpath/"r", "config", "tmexclude.keep", ".env"
    repo = Shellwords.escape(testpath/"r")
    planned = shell_output("#{bin}/git-tmexclude -n -C #{repo}")
    assert_match "#{testpath}/r/build", planned
    refute_match ".env", planned
  end
end
