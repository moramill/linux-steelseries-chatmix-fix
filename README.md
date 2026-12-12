# Linux SteelSeries ChatMix Fix

Because there is no official SteelSeries GG app on Linux, SteelSeries Arctis headsets with a physical ChatMix dial expose separate `Game` and `Chat` audio sinks. When moving from Windows to linux I have encountered an issue, where I couldn't use both channels at the same time.

This is lightweight, WirePlumber fix your SteelSeries Arctis headset. There is no channels—no background daemons, GUIs, or `sudo` required.

## Quick Install

Automatically detects your WirePlumber version (`0.4` or `0.5+`) and installs the proper configuration into your user directory:

```bash
curl -fsSL https://raw.githubusercontent.com/moramill/linux-steelseries-chatmix-fix/refs/heads/main/install.sh | bash
```

## Supported Distributions

* **Bazzite** (✅ Confirmed — WirePlumber 0.5+)
* **Linux Mint (22+)** (✅ Confirmed — WirePlumber 0.4)
* **SteamOS / Steam Deck (3.6+)** (🧪 Testing required)
* **Fedora / Silverblue / Kinoite / Bluefin / Aurora** (🧪 Testing required)
* **Arch Linux / CachyOS / Nobara** (🧪 Testing required)
* **Ubuntu (24.04 LTS & newer)** (🧪 Testing required)

## Tested Headsets & Call for Testers

This fix targets classic SteelSeries Arctis headsets that natively expose hardware `Game` and `Chat` sinks. *(Note: Newer Nova headsets rely on software-emulated ChatMix via USB HID rather than dual hardware sinks and are not supported by this config).*

| Headset Model | Status | Notes |
|---|---|---|
| **Arctis 5** | ✅ Confirmed | Tested on Bazzite & Linux Mint |
| **Arctis 7 / 7+ / 7P / 7X** | 🧪 Needs Testing | |
| **Arctis 9** | 🧪 Needs Testing | |
| **Arctis Pro (Wired/Wireless)** | 🧪 Needs Testing | |

### How to Report an Edge Case
If this does not work on your SteelSeries Arctis headset, please open a **GitHub Issue** and include:
1. Your **Linux distro** and **headset model**
2. The output of:
   ```bash
   pactl list sinks short | grep -i steelseries
   ```

## Uninstall

Remove the config file and restart WirePlumber:

```bash
rm -f ~/.config/wireplumber/wireplumber.conf.d/50-arctis.conf ~/.config/wireplumber/main.lua.d/50-arctis.lua
systemctl --user restart wireplumber
```
