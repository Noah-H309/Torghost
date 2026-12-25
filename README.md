# TorGhost — Maintained Update 

TorGhost is an anonymization script that redirects all internet traffic through the SOCKS5 Tor proxy. DNS requests are also routed through Tor, preventing DNS leaks. The script also blocks unsafe packets from leaving the system — some packets, like ping requests, can compromise your identity.

Please do not use it for illegal or unethical purposes.

**This is a maintained continuation of the original [SusmithKrishnan/torghost](https://github.com/SusmithKrishnan/torghost) repository, which was archived by its owner. It fixes build issues that prevent the original from working on current Debian-based distributions.**

## Supported platforms

Any current Debian-based distribution (Debian 11+, Kali, Ubuntu 20.04+, Mint, ParrotOS). 

## Build and install from source
Before installation make a backup of your system with a tool like Timeshift.

```bash
git clone https://github.com/Noah-H309/Torghost
cd Torghost
chmod +x build.sh
./build.sh
```

The build script handles all dependencies and building issues automatically:

- Installs all necessary prerequisites via apt
- Falls back to pip (with `--break-system-packages` where needed)
- Compiles against whatever Python 3 version your system provides

## Usage

sudo torghost -s

```text
  -s      --start        Start Torghost
  -r      --switch       Request new tor exit node
  -x      --stop         Stop Torghost
  -h      --help         Print this help and exit
  -u      --update       Checks for updates
```

## Credits & License

- **Original version:** [Susmith Krishnan](https://github.com/SusmithKrishnan) — [github.com/SusmithKrishnan/torghost](https://github.com/SusmithKrishnan/torghost)
- **Build fixes and maintenance:** Nobody

Licensed under the **GNU General Public License v3.0** — same as the original project. See the `LICENSE` file. Derivative works must remain GPL-3.0 and retain attribution to the original author.

<img width="1920" height="971" alt="Ubuntu 26 04" src="https://github.com/user-attachments/assets/a4cb94a9-6b3d-4359-8098-24f83532bb7f" />
<img width="1914" height="974" alt="Kali 2026 3" src="https://github.com/user-attachments/assets/18c80091-5cb2-446b-9888-0ad9bb8ddbe2" />
<img width="1901" height="962" alt="Debian 13 7 0" src="https://github.com/user-attachments/assets/a093559b-ff41-4db3-9e33-781f8726d5d5" />
