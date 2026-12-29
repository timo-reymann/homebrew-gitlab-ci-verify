homebrew-gitlab-ci-verify
===
[![Standard Readme Style](https://img.shields.io/badge/readme%20style-standard-brightgreen.svg?style=flat-square)](https://github.com/RichardLitt/standard-readme)
[![LICENSE](https://img.shields.io/github/license/timo-reymann/homebrew-gitlab-ci-verify)](https://github.com/timo-reymann/homebrew-gitlab-ci-verify/blob/main/LICENSE)


<p align="center">
  <img width="300" src="https://brew.sh/assets/img/homebrew-256x256.png">
</p>

<p align="center">
HomeBrew formula for <a href="https://github.com/timo-reymann/gitlab-ci-verify">gitlab-ci-verify</a>.
  </p>

## Install

```bash
brew tap timo-reymann/gitlab-ci-verify
brew install gitlab-ci-verify
```

## Releasing

New versions are released via the pipeline in gitlab-ci-verify.

Its achieved by calling `generate.py` with the appropriate parameters.
This will take `formula.template` and manipulate it with builtin python `string.Template` to generate the formula ruby file.

Afterwards simply pushing the changes.

### Automatic updates

The `update-formula` workflow in this repository keeps the formula in sync with the latest stable release of gitlab-ci-verify:

- it runs daily, on every `repository_dispatch` with event type `upstream-release`, and on manual `workflow_dispatch`
- it looks up the latest stable release via the GitHub `/releases/latest` endpoint (pre-releases are ignored), compares it against the version pinned in `gitlab-ci-verify.rb`, and regenerates the formula with the sha256 checksums of the darwin release assets

Trigger a regeneration manually with:

```bash
gh api repos/timo-reymann/homebrew-gitlab-ci-verify/dispatches -f event_type=upstream-release
```

## License
This project is licensed under the terms of the [LICENSE](./LICENSE) file.
