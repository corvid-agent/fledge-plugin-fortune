# fledge-plugin-fortune

Random fortune cookies, tech wisdom, and inspirational quotes. 46 fortunes across 4 categories, displayed in bordered output.

## Install

```bash
fledge plugins install corvid-agent/fledge-plugin-fortune
```

## Usage

```bash
fledge fortune <command> [options]
```

## Commands

| Command | Description |
|---------|-------------|
| `random [--category <CATEGORY>]` | Show a random fortune (default when no command given) |
| `categories` | List available fortune categories with counts |
| `zen` | Show a random programming zen/philosophy quote |

### Categories

- `wisdom` (10 fortunes) -- Classic fortune cookie wisdom and inspirational quotes
- `tech` (14 fortunes) -- Real quotes from tech luminaries
- `zen` (12 fortunes) -- Programming philosophy and design principles
- `humor` (10 fortunes) -- Funny tech one-liners

## Examples

```bash
fledge fortune
fledge fortune random
fledge fortune random --category tech
fledge fortune zen
fledge fortune categories
```

## License

MIT
