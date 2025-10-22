# Pokemon Fetch

A bash script that displays a random Pokemon sprite alongside your system information using `fastfetch` (or any other system info fetcher). Perfect for making your terminal more fun and colorful!

Inspired by [pokefetch](https://github.com/Discomanfulanito/pokefetch), but extended to support the full list of Pokemon.

## Features

- Displays a random Pokemon from a complete list of all Pokemon
- Works with any system info fetcher (fastfetch, neofetch, etc.)
- Automatic sprite centering and padding
- Support for local or remote Pokemon lists
- Customizable dimensions and padding

## Dependencies

You need to install the following dependencies:

### Required
- `cargo` - Rust package manager (for installing pokeget-rs)
- `pokeget-rs` - Pokemon sprite fetcher

```bash
# Install Rust and Cargo (if not already installed)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Install pokeget-rs
cargo install pokeget
```

### Recommended
- `fastfetch` - Modern system info fetcher (or use `neofetch`, `screenfetch`, etc.)

```bash
# Ubuntu/Debian
sudo apt install fastfetch

# Arch Linux
sudo pacman -S fastfetch

# macOS
brew install fastfetch
```

## Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/pokemon-fetch.git
cd pokemon-fetch
```

2. Make the script executable:
```bash
chmod +x pokemon.sh
```

3. (Optional) Move it to your PATH:
```bash
sudo cp pokemon.sh /usr/local/bin/pokemon-fetch
```

## Usage

### Basic Usage

Run the script with default settings (uses `~/LOCAL_PATH/pokemon.txt`):
```bash
./pokemon.sh
```

### Custom Pokemon List

Specify a custom Pokemon list file:
```bash
./pokemon.sh /path/to/your/pokemon.txt
```

Or use a remote URL:
```bash
./pokemon.sh https://example.com/pokemon.txt
```

### Custom Fetcher

Use a different system info fetcher:
```bash
FETCHER=neofetch ./pokemon.sh
```

### Run on Terminal Startup

Add to your shell config file (`~/.bashrc`, `~/.zshrc`, etc.):
```bash
# Run pokemon-fetch on terminal startup
~/path/to/pokemon-fetch/pokemon.sh
```

## Configuration

You can customize the script by modifying these variables at the top of `pokemon.sh`:

```bash
# Path to your pokemon list
POKEMON_LIST_URL="${1:-$HOME/LOCAL_PATH/pokemon.txt}"

# Your preferred fetcher
FETCHER="${FETCHER:-fastfetch}"

# Padding adjustments
EXTRA_PADDING_H=2  # Vertical padding
EXTRA_PADDING_W=0  # Horizontal padding

# Sprite width (default: 38)
WIDTH=38
```

## Pokemon List Format

The `pokemon.txt` file should contain Pokemon names separated by newlines:
```
pikachu
charizard
bulbasaur
mewtwo
...
```

## How It Works

1. Loads a list of Pokemon from a local file or URL
2. Randomly selects one Pokemon from the list
3. Fetches the Pokemon sprite using `pokeget`
4. Calculates padding to center the sprite alongside your system info
5. Displays both together using your chosen fetcher

## Troubleshooting

**Sprite not centered properly:**
- Adjust `EXTRA_PADDING_H` and `EXTRA_PADDING_W` values
- Try modifying the `WIDTH` variable

**Script can't find pokemon.txt:**
- Update the path in line 6 of `pokemon.sh` or pass the path as an argument
- Make sure the file exists and is readable

**Fetcher compatibility issues:**
- Some fetchers may require different padding arguments
- Check your fetcher's documentation for logo padding options

## Credits

- Original concept: [Discomanfulanito/pokefetch](https://github.com/Discomanfulanito/pokefetch)
- Pokemon sprites: [pokeget-rs](https://github.com/talwat/pokeget)
- Optimized for full Pokemon list support

## License

This project is open source and available under the MIT License.

## Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the issues page.
