# sysinfo

A tiny Bash tool that prints a quick summary of your Linux system.

## Install

```bash
git clone https://github.com/YOUR-USERNAME/sysinfo-tool.git
cd sysinfo-tool
sudo ./install.sh        # or: sudo make install
```

## Usage

```bash
sysinfo              # everything
sysinfo --cpu        # CPU and load
sysinfo --memory     # memory usage
sysinfo --disk       # root disk usage
sysinfo --network    # IP addresses
sysinfo --json       # JSON output
```

## Development

```bash
make test            # run tests
make lint            # needs shellcheck
```

## License

MIT
