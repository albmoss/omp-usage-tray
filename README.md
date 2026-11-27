<div align="center">

# omp usage tray

A Windows taskbar widget that shows how much quota you have left across locally signed-in AI providers:
Codex, Claude Code, Antigravity (`agy`), and GitHub Copilot.

<img src="docs/strip.png" alt="The widget in the taskbar" width="735">

</div>

## What it shows

Each provider has its logo between two arcs. The left arc and number are the short window (such as 5 hours),
the right ones the longer window (such as 7 days or 30 days), and under each number is the time until that
window resets. The numbers are what is left, so 100% means untouched.

Left click opens Details with the account, the clock time each limit resets, extra limits such as
model-specific pools, and any provider that did not fit on the taskbar. Right click opens a menu where
you can move the widget to the left or right side of the taskbar, pick the display whose taskbar shows
it when you have more than one, or quit. On a second display the widget stays visible while a fullscreen
app covers the main one.

<p align="center">
  <img src="docs/details.png" alt="Details popup" width="336">
</p>

The widget starts when you sign in to Windows and keeps running until you quit it from the menu.
It follows the light or dark taskbar theme and the display scaling. When the taskbar gets crowded,
the providers with the most quota left are hidden first. Screenshots use made-up data.

## Install

You need Windows 11 (Windows 10 is untested) and at least one signed-in local CLI account
(Codex, Claude Code, `agy`, or GitHub Copilot). The widget is compiled with the
.NET Framework that ships with Windows.

```bat
git clone https://github.com/albmoss/omp-usage-tray.git
cd omp-usage-tray
install.cmd
```

`install.cmd` builds the widget into `%LOCALAPPDATA%\omp-usage-tray\`, starts it and registers it to
start at sign-in (`HKCU\Software\Microsoft\Windows\CurrentVersion\Run`). Run `install.cmd` again
after pulling updates, and `uninstall.cmd` to remove everything.

## How it works

<p align="center">
  <img src="docs/how_it_works.svg" alt="Local provider accounts feed the taskbar widget. usage.tsv keeps the last snapshot." width="880">
</p>

Once a minute the widget checks each locally signed-in provider in parallel. It reads credentials
read-only from Codex (`~/.codex/auth.json`), Claude Code (`~/.claude/.credentials.json`),
and GitHub Copilot (`github-copilot/apps.json` or `hosts.json`)
to query their quota endpoints directly over HTTPS, and runs `agy -p /usage --output-format json` for
Antigravity Gemini limits. Providers you are not signed into are skipped. The last snapshot, including
any account emails shown in Details, stays in `%LOCALAPPDATA%\omp-usage-tray\`.

On Windows 11 24H2 and newer, `agy.exe` and its subprocesses share one windowless console so no console
window flashes.

While running, the widget also serves the latest snapshot on loopback at `http://127.0.0.1:47891/t3`
(all providers) and `http://127.0.0.1:47891/t3/antigravity` (Antigravity only) in T3 Code's HTTP quota
source format (`version: 1`).

## Limitations

- Only horizontal taskbars. With a vertical taskbar you still get the tray icon, which always stays
  on the main display.
- The left position works only with a centered taskbar.
- Antigravity quotas require `agy.exe` on `PATH` or in `%LOCALAPPDATA%\agy\bin\`. Credential files are
  read-only, so an expired OAuth access token updates after you use its CLI again.

## Credits

Provider logos come from [Simple Icons](https://simpleicons.org) (Claude, Gemini, GitHub Copilot from
16.35.0, OpenAI from 15.22.0, CC0) and [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Google_Antigravity_Logo.svg)
(Antigravity). They are trademarks of their owners. This project is not affiliated with Anthropic,
OpenAI, Google or GitHub.

## License

[MIT](LICENSE)
