# mnemonic-password-generator

Generate mnemonic word-based passwords using the `mnencode` binary from the
[`singpolyma/mnemonicode`](https://github.com/singpolyma/mnemonicode) release.

Output format is dot-separated words, for example:

`river.cedar.orbit`

## Requirements

- Docker

## Install

Run from the project directory:

```sh
./install.sh
```

This does two things:

1. Builds the Docker image tagged as `mnemonic-password-generator`.
2. Installs a wrapper script at `$HOME/.local/bin/mnemonic-password-generator`.

## Usage

If `$HOME/.local/bin` is in your `PATH`:

```sh
mnemonic-password-generator
```

By default, it prints 3 words.

Pass a custom word count:

```sh
mnemonic-password-generator 7
```

## Direct Docker usage

You can also run the image directly:

```sh
docker run --rm --platform linux/amd64 mnemonic-password-generator
docker run --rm --platform linux/amd64 mnemonic-password-generator 12
```

## Notes

- The image uses `linux/amd64` because upstream release binaries are amd64.
- On arm64 hosts, `--platform linux/amd64` avoids platform mismatch warnings.
