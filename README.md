# homebrew-git-tmexclude

Homebrew tap for [git-tmexclude](https://github.com/tnayuki/git-tmexclude) — keep what git ignores
out of Time Machine, but keep backing up the files that matter.

```sh
brew install tnayuki/git-tmexclude/git-tmexclude
```

The formula installs the script from the source archive of git-tmexclude's matching `vX.Y.Z` tag.
It runs on the Xcode Command Line Tools' `git` and `python3`, so it pulls in nothing else. The hook
needs git 2.54 or later; `git tmexclude --install` checks and refuses on an older one.

Nothing is protected until you write `tmexclude.keep` in `~/.gitconfig` — read the
[setup](https://github.com/tnayuki/git-tmexclude#setup) before running it.

The `url` and `sha256` here are updated by hand once the tag exists — nothing commits to this
repository automatically.
