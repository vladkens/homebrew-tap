<div align="center">

<h1>🍺 vladkens/tap</h1>

**Small, fast tools for your Mac, served by Homebrew**

[<img src="https://badges.ws/badge/brew%20tap-vladkens%2Ftap-fbb040?logo=homebrew" alt="brew tap vladkens/tap" />](#-how-to-pour)
[<img src="https://badges.ws/badge/follow-@uid127-black" alt="follow @uid127" />](https://x.com/uid127)
[<img src="https://badges.ws/badge/-/buy%20me%20a%20coffee/ff813f?icon=buymeacoffee&label" alt="donate" />](https://buymeacoffee.com/vladkens)

</div>

Everything [I](https://github.com/vladkens) make that `brew` can install, in one place. All of it is open source, most of it is in Rust, and some of it runs on Linux too. Find your problem on the menu, then pour:

```sh
brew install vladkens/tap/dudl    # or any other name from the menu
```

## 🍻 On tap

<table>
<tr>
<td width="50%" valign="top">
<h3>💽 <a href="https://github.com/vladkens/dudl">dudl</a></h3>
<i>“Where did my disk space go?”</i><br>
Folders by size while it scans, and a key to delete them<br>
<sub>Apple silicon</sub>
</td>
<td width="50%" valign="top">
<h3>🔑 <a href="https://github.com/vladkens/kc">kc</a></h3>
<i>“My API keys sit in <code>.env</code> files”</i><br>
Kept in the macOS Keychain, handed to the commands that need them<br>
<sub>Apple silicon</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<h3>🐳 <a href="https://github.com/vladkens/lodka">lodka</a></h3>
<i>“Docker is slow and eats my RAM”</i><br>
A free Docker Desktop alternative, up in under a second<br>
<sub>Apple silicon, macOS 26+</sub>
</td>
<td width="50%" valign="top">
<h3>🧪 <a href="https://github.com/vladkens/trivm">trivm</a></h3>
<i>“Does my app work on Windows?”</i><br>
macOS, Linux and Windows VMs where a coding agent tests it<br>
<sub>Apple silicon, macOS 27+</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<h3>🍪 <a href="https://github.com/vladkens/unjar">unjar</a></h3>
<i>“curl needs my browser's login”</i><br>
Your browser's cookies for curl, yt-dlp and scripts<br>
<sub>Apple silicon</sub>
</td>
<td width="50%" valign="top">
<h3>🎙️ <a href="https://github.com/vladkens/wavo">wavo</a></h3>
<i>“What did they say on that call?”</i><br>
Speech to text on your own GPU, nothing sent to a cloud<br>
<sub>Apple silicon, Linux</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<h3>☕ <a href="https://github.com/vladkens/awake">awake</a></h3>
<i>“My Mac fell asleep mid-build”</i><br>
A cup in the menu bar keeps it up as long as you choose<br>
<sub>Any Mac, macOS 13+</sub>
</td>
<td width="50%" valign="top">
<h3>🧩 <a href="https://github.com/vladkens/ecloop">ecloop</a></h3>
<i>“I'm hunting a Bitcoin puzzle”</i><br>
A fast secp256k1 key search on the CPU<br>
<sub>Any Mac, Linux</sub>
</td>
</tr>
</table>

Looking for [macmon](https://github.com/vladkens/macmon), the monitor for Apple silicon? It moved up to Homebrew itself: `brew install macmon`.

## 🚰 How to pour

### One tool

```sh
brew install vladkens/tap/kc
```

The full name does it all: Homebrew adds this tap and trusts `kc` alone.

### The whole tap

```sh
brew tap vladkens/tap       # add the tap
brew trust vladkens/tap     # let Homebrew load everything in it
brew install dudl kc unjar  # short names work from now on
```

### In a Brewfile

```ruby
tap "vladkens/tap", trusted: true
brew "dudl"
cask "awake"
```

### Later

```sh
brew upgrade dudl            # the newest version
brew uninstall dudl          # remove a tool
brew untap vladkens/tap      # remove the tap
```

## 🤝 Why Homebrew asks for trust

A tap is Ruby code that runs on your machine, so since version 6 Homebrew loads only the taps you trust. Without it you get `Refusing to load formula … from untrusted tap`, and `brew trust` is the answer.

- 👀 **Read before you trust**: each tool here is one short file
- 🎯 **Trust one tool, not all**: `brew trust --formula vladkens/tap/kc`
- 🔏 Every download is checked against the SHA-256 in its file
- 🔄 A tool's own release updates its file, so the version here is the latest
- ↩️ Changed your mind? `brew untrust vladkens/tap`

## 🐛 Something's off?

If a tool misbehaves, open an issue in its own repo, linked in the menu. If it won't install, [open one here](https://github.com/vladkens/homebrew-tap/issues).
