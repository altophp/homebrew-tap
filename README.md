# altophp/homebrew-tap

Homebrew formulae for altophp command-line tools.

## Install

```
brew install altophp/tap/<tool>
```

For example:

```
brew install altophp/tap/frontmatter
```

`brew install altophp/tap/<tool>` auto-taps this repository, so a separate
`brew tap altophp/tap` is not required.

## Tools

| Formula | Command | Description |
| --- | --- | --- |
| `frontmatter` | `frontmatter` | Extract front matter from files |

## How it works

Each `Formula/<tool>.rb` points at a phar published by that tool's `-cli` repo
release. On every release the `url`, `sha256`, and `version` are bumped
automatically by a pull request that CI installs and tests, then auto-merges
(green only). The pipeline lives in `altophp/.github` (`release-phar.yml`).

Requires the repo setting "Allow auto-merge" plus a branch-protection rule on
`main` requiring the `test` check.
