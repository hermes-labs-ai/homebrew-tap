# Hermes Labs Homebrew tap

Install Hermes Labs command-line tools through one shared Homebrew tap. This is
maintained by Hermes Labs; it is not the Homebrew core collection or an independent
endorsement. Product source, issues, and releases remain in each tool's repository.

## Install a tool

With [Homebrew](https://brew.sh/) installed, use Hermes Gate for repository
completion and Git policy checks.

```sh
brew tap hermes-labs-ai/tap
brew install hermes-labs-ai/tap/hermes-gate
hermes-gate --version
```

Use Kwik-e-Gate to run repository-defined checks and save a PASS or FAIL
receipt. Review the [Kwik-e-Gate formula](Formula/kwik-e-gate.rb) before installing.

```sh
brew install hermes-labs-ai/tap/kwik-e-gate
kwik-e-gate --version
```

Use [Eval Coverage Check](Formula/eval-coverage-check.rb) to compare two
Inspect JSON exports against a saved roster. [Try two runs that both score
50%](https://hermes-labs-ai.github.io/eval-coverage-check/#pair=%7B%22ci%22%3A1%2C%22ic%22%3A1%7D)
or run the command beside your own files. Replace `match` with your scorer key.

```sh
brew install hermes-labs-ai/tap/eval-coverage-check
eval-coverage-check pair --markdown before.json after.json planned.json match
```

The Markdown note includes a runnable example. Check the counts and status
before sharing them. Omit `--markdown` for the usual JSON receipt.

Use [SuperSearch](Formula/hermes-supersearch.rb) to see which sources answered
a saved search. Run this beside your `receipt.json`. The coverage check works
offline and leaves the receipt unchanged.

```sh
brew install hermes-labs-ai/tap/hermes-supersearch
supersearch --help | grep -Fq 'supersearch receipt-coverage ' &&
  supersearch receipt-coverage receipt.json
```

Keep the help check and coverage command together. Older versions can treat
`receipt-coverage` as a public search query. If the check fails, use
`command -v supersearch` to see which installation is first on your PATH.

Use [LintLang](Formula/lintlang.rb) to check for conflicting instructions.
This example reports `H6`. Remove the Markdown request and rerun for `PASS`.

```sh
brew install hermes-labs-ai/tap/lintlang
lintlang --version
printf '%s\n' 'Reply only in JSON.' 'Reply only in Markdown.' |
  lintlang scan - --stdin-filename AGENTS.md
```

Use [Little Canary](Formula/little-canary.rb) to replay two recorded model
responses offline. Expect `PASS` for the first and `BLOCK` for the second.

```sh
brew install hermes-labs-ai/tap/little-canary
little-canary --version
little-canary demo --replay
```

Use the fully qualified `hermes-labs-ai/tap/<formula>` name to select this tap.
The [Formula directory](Formula) is the current package inventory. Each formula
records its source release, checksum, dependencies, homepage, and executable test.
Follow the linked product documentation for usage and limitations.

If your Homebrew version requests tap trust, review the selected formula and use
`brew trust --formula hermes-labs-ai/tap/<formula>` for that tool. You do not need
to grant trust to the entire tap. See [Homebrew's trust guidance](https://docs.brew.sh/Tap-Trust).

## Update or remove

```sh
brew update
brew outdated
brew upgrade hermes-labs-ai/tap/hermes-gate
# When you no longer need the installed tool:
brew uninstall hermes-labs-ai/tap/hermes-gate
```

The tap packages specific released versions. It does not automatically follow a
product's newest release until its formula is updated and tested.

## Maintain this tap

Keep all Hermes Homebrew formulas in this repository under `Formula/`. Do not
create a repository per package or copy product source into the tap.

For each addition or version update:

1. Use a published source archive, verify its SHA-256, and declare every runtime
   and build dependency. Keep Python dependencies isolated with Homebrew's
   virtual-environment helper.
2. Give the formula a test that exercises a useful behavior without credentials,
   paid services, or network model calls. Keep product tests in the product repo.
3. Run `brew audit --strict`, install from source, and run `brew test` using the
   fully qualified formula name. The repository workflow repeats these checks on
   macOS for every formula before merge. A passing macOS run does not establish
   Linux compatibility.
4. Submit a focused pull request with source-release links, test evidence,
   maintainer affiliation, and truthful autonomous-system attribution when used.
   A maintainer reviews the diff and passing checks before merging.

Use [tap issues](https://github.com/hermes-labs-ai/homebrew-tap/issues) for packaging
failures or stale versions; use the product's issue tracker for tool behavior.
The workflow can also be run manually to check upstream dependency changes.
See [Homebrew's tap maintenance guide](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap).

**Affiliation:** `homebrew-tap` is maintained by Hermes Labs; Rolando Bosch is the founder of Hermes Labs.

<!-- hermes-labs:attribution v1 -->
<!-- hermes-labs:selection autonomous -->
This contribution was autonomously selected and produced by agents through [Hermes Labs](https://hermes-labs.ai)’ engineering infrastructure. [Rolando Bosch](https://github.com/roli-lpci) is the responsible human contributor and authorized publication from his personal GitHub account.
<!-- /hermes-labs:attribution -->
