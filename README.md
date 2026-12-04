# MacHunt for Homebrew

Install the MacHunt 3.0 RC2 command-line tool on macOS 15 or newer. Homebrew compiles its Swift source using Apple’s Command Line Tools.

```sh
brew install mobinert/tap/machunt
machunt check --open
```

If you already use the tap, run `brew update` followed by `brew upgrade mobinert/tap/machunt`.

To try the report with fictional data, run `machunt demo --open` or open the [public sample](https://mobinert.github.io/machunt/demo/report.html).

The graphical Mac app is available separately as a universal ZIP for Intel and Apple Silicon Macs. The release notes include its signing status and local build instructions. [Download the app and view the checksums](https://github.com/mobinert/machunt/releases/tag/v3.0.0-rc.2)

To remove the CLI, run `brew uninstall machunt`. Find source archives, checksums, and release notes in [MacHunt releases](https://github.com/mobinert/machunt/releases).
