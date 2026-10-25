<div align="center">

# omp usage tray

A Windows taskbar widget that shows how much quota you have left with every provider logged into
[oh-my-pi (`omp`)](https://github.com/can1357/oh-my-pi).

<img src="docs/strip.png" alt="The widget in the taskbar" width="735">

</div>

## What it shows

Each provider has its logo between two arcs. The left arc and number are the 5-hour window, the right
ones the 7-day window, and under each number is the time until that window resets. The numbers are
what is left, so 100% means untouched.

Left click opens Details with the account, the clock time each limit resets, extra limits such as
Antigravity's second quota pool or Codex's gpt-reserve, and any provider that did not fit on the
taskbar. Right click opens a menu where you can move the widget to the left or right side of the
taskbar, pick the display whose taskbar shows it when you have more than one, or quit. On a second
display the widget stays visible while a fullscreen app covers the main one.

<p align="center">
  <img src="docs/details.png" alt="Details popup" width="336">
</p>

The widget starts when you sign in to Windows and keeps running until you quit it from the menu, so
the numbers stay current even when omp is closed. It follows the light or dark taskbar theme and the
display scaling. When the taskbar gets crowded, the providers with the most quota left are hidden
first. Screenshots use made-up data.

## Install

You need Windows 11 (Windows 10 is untested) and omp with at least one provider logged in. The widget
is compiled with the .NET Framework that ships with Windows, so there is nothing else to install.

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
  <img src="docs/how_it_works.svg" alt="Every minute the widget runs omp usage --json and redraws from its output; usage.tsv keeps the last snapshot" width="880">
</p>

Once a minute the widget runs `omp usage --json` in the background, the same reports `omp usage`
prints. omp answers from its cache and asks the providers again only when the cached reports are a
few minutes old. The widget saves the last snapshot to `usage.tsv` so it has something to show right
after sign-in, and redraws once a minute for the countdowns. The data, including the account emails
shown in Details, stays in `%LOCALAPPDATA%\omp-usage-tray\`.

## Limitations

- Only horizontal taskbars. With a vertical taskbar you still get the tray icon, which always stays
  on the main display.
- The left position works only with a centered taskbar.
- A provider appears only if `omp usage` reports percentage limits for it.
- `omp` must be on `PATH`. The widget reads the JSON output of `omp usage`, so an omp update that
  changes it may require an update here.

## Credits

Provider logos come from [Simple Icons](https://simpleicons.org) (Claude, Gemini, GitHub Copilot from
16.35.0, OpenAI from 15.22.0, CC0) and [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Google_Antigravity_Logo.svg)
(Antigravity). They are trademarks of their owners. This project is not affiliated with Anthropic,
OpenAI, Google or GitHub.

## License

[MIT](LICENSE)
