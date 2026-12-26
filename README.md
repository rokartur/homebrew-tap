# Homebrew tap

Install [git-airfield](https://github.com/rokartur/git-airfield) on macOS or Linux, on arm64 or x86_64.

```sh
brew install rokartur/tap/git-airfield
git airfield --version
```

To upgrade, run `brew update` and `brew upgrade git-airfield`. If you previously used the shell installer, check `which -a git-airfield` to see which copy your shell uses.

Up to v0.2.0 the formula was called `git-runway`. `brew upgrade` does not move you to the new name: run `brew uninstall git-runway`, then the install command above. `git runway` stays as a second name of the same binary.

The update workflow checks the latest stable GitHub release daily and can also run manually. It updates the formula only when a new version has all four archives with SHA-256 digests.
