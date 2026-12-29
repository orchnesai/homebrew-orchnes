# ORCHNES Homebrew tap (preview)

This is the independent, third-party ORCHNES tap for [ORCHNES CLI](https://github.com/orchnesai/orchnes-cli). It is free and open source. It is **not part of Homebrew Core**, and publication here does not imply approval or endorsement by the Homebrew project.

> **Preview status:** The exact formula has passed Homebrew's strict audit and download/staging checks for both Intel and Apple Silicon using macOS Sequoia simulation on Linux. The corrected formula has not yet completed a native macOS install/test/uninstall. Apple Silicon execution has not yet been verified. Use in a non-production environment until those checks are complete.

## Try the preview

On macOS with Homebrew installed:

```sh
brew tap orchnesai/orchnes
```

Review [the formula](Formula/orchnes.rb) before trusting it. If your Homebrew version requires explicit formula trust, use:

```sh
brew trust --formula orchnesai/orchnes/orchnes
```

Then try the pinned **v0.3.0** release:

```sh
brew install orchnesai/orchnes/orchnes
orchnes --version
brew test orchnesai/orchnes/orchnes
```

Expected version: `orchnes 0.3.0`. The formula includes a synthetic skill validation/install test and a missing-reference negative check. These commands are documented for preview testing, not claimed as verified native execution of this corrected formula.

Remove it:

```sh
brew uninstall orchnesai/orchnes/orchnes
brew untap orchnesai/orchnes
```

## Verification scope

| Check | Result |
| --- | --- |
| Exact formula SHA-256 | `823d10bbb2084e6438bea22bcc8b8dca3cb5c0184e0a1fa6a0067437aad4b0ef` |
| Official Homebrew 7.0.24 strict audit, simulated macOS Sequoia / Intel | Passed (Linux host) |
| Official Homebrew 7.0.24 strict audit, simulated macOS Sequoia / ARM64 | Passed (Linux host) |
| Pinned source archive / MIT license staging | Passed |
| Both architecture-specific resource download, SHA-256, staging and Mach-O header checks | Passed (no executable run) |
| Prior native Intel Homebrew binary smoke | Passed for the same release binary using the earlier formula; that earlier formula failed strict audit and is not published here |
| Corrected formula native Intel install/test/uninstall | Not run (runner job was canceled before steps started) |
| Native Apple Silicon CLI execution | Not run (runner jobs canceled before execution) |

The strict audit used Homebrew 7.0.24 and its portable Ruby 4.0.10, with all 41 dependency gems verified against the official lockfile and installed offline. The audit command was `brew audit --strict --os=sequoia --arch=all` against this exact formula in an isolated local tap; debug output recorded both `intel` and `arm`.

The formula fetches the pinned [v0.3.0 source archive and release assets](https://github.com/orchnesai/orchnes-cli/releases/tag/v0.3.0). The checked-in release digests are:

| Asset | SHA-256 |
| --- | --- |
| Source archive | `7da52c50ab45040fc49908b7855573d3ac567e00aa4e72121ab67d4601e244da` |
| macOS Intel | `42964edf7266f9c485ee784e62e4b4f97adc77912117ab7318c8cb884435d6ed` |
| macOS Apple Silicon | `9105cd118bfa13cd5dd1132c7cd0612e5eaacb0882f29846729559317b8e3e4b` |

The formula bundles the upstream MIT license and installs the release executable without recompiling Rust. SHA-256 verification checks the bytes of the published assets; it is not a claim of independent signing/notarization verification.

Recorded native runner evidence:

- [Earlier Intel Homebrew binary smoke](https://github.com/orchnesai/orchnes-cli/actions/runs/52555337929/job/162608162985), actual install/version/checksum/test/uninstall succeeded; its strict audit failed.
- [Corrected resource formula native Intel job](https://github.com/orchnesai/orchnes-cli/actions/runs/52556030436/job/162610575127), canceled before execution.
- [Native Apple Silicon job](https://github.com/orchnesai/orchnes-cli/actions/runs/52553191642/job/162600629267), canceled before execution.

For issues, reproduction details and contributions, see [ORCHNES CLI](https://github.com/orchnesai/orchnes-cli). Do not include credentials or private project data in public issue reports.

## License

The formula is distributed under the [MIT License](LICENSE). The upstream CLI's original copyright and license are preserved.
