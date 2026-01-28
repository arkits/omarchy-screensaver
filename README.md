# Omarchy Screensaver

A terminal-based screensaver for macOS that displays the Omarchy logo with animated text effects using `terminaltexteffect`.

## Features

- Displays the Omarchy logo with random animated text effects
- Prevents system sleep while running using `caffeinate`
- Hides cursor during screensaver display
- Exits on any keyboard input
- Automatically cycles through different effects

## Requirements

- macOS
- `uvx` (from [uv](https://github.com/astral-sh/uv)) - for running `terminaltexteffect`
- `terminaltexteffect` package (automatically installed via `uvx`)

## Installation

1. Install `uv` if you haven't already:
   ```bash
   curl -LsSf https://astral.sh/uv/install.sh | sh
   ```

2. Make the script executable:
   ```bash
   chmod +x screensaver.sh
   ```

3. (Optional) Place your logo file at `~/.config/omarchy/branding/screensaver.txt` for a custom logo, or use the included `logo.txt` file.

## Usage

Run the screensaver:
```bash
./screensaver.sh
```

The screensaver will:
- Display the Omarchy logo with random animated effects
- Prevent your Mac from sleeping
- Hide the cursor
- Exit when you press any key

To stop the screensaver, simply press any key on your keyboard.

## How It Works

1. The script sets the terminal background to black and hides the cursor
2. It starts `caffeinate` to prevent the system from sleeping
3. It runs `uvx terminaltexteffect` with random effects (excluding `dev_worm`)
4. The effect runs at 120 FPS with the logo centered on screen
5. When any keyboard input is detected, it cleans up and exits

## Configuration

The script looks for the logo file in this order:
1. `~/.config/omarchy/branding/screensaver.txt` (if it exists)
2. `logo.txt` in the script's directory (fallback)

You can customize the effects by modifying the `uvx terminaltexteffect` command in the script. See the `terminaltexteffect` documentation for available options.

## License

[Add your license here]
