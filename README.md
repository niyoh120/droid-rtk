# RTK Droid Plugin

RTK integration plugin for Factory Droid - automatically rewrites Execute commands for token savings.

## Requirements

- [rtk](https://github.com/rtk-ai/rtk) >= 0.23.0 installed and available in PATH

## Installation

### Add the marketplace

```bash
droid plugin marketplace add https://github.com/YOUR_USERNAME/droid-rtk.git
```

### Install the plugin

```bash
droid plugin install rtk@rtk-plugins
```

## How it works

When Droid uses the `Execute` tool, this plugin automatically rewrites commands to use `rtk` for token-optimized output:

- `ls -la` → `rtk ls -la`
- `cat file.txt` → `rtk read file.txt`
- `git status` → `rtk git status`
- And more...

This is based on the RTK rewrite registry and provides significant token savings for common CLI operations.

## Manual Installation

If you prefer manual installation, add the following to your `~/.factory/settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Execute",
        "hooks": [
          {
            "type": "command",
            "command": "/path/to/rtk-rewrite.sh",
            "timeout": 5
          }
        ]
      }
    ]
  }
}
```

## License

MIT
