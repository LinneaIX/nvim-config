# nvim-config

My personal Neovim configuration for competitive programming, built on top of [LazyVim](https://www.lazyvim.org/).

Designed around a simple workflow: write code, compile, test, and move on. No completion suggestions or unnecessary distractions while solving problems.

Currently used on Arch Linux (WSL) with WezTerm.

## Features

- **Completion disabled** — `blink.cmp` popups and ghost text are disabled to keep the editor distraction-free. Command-line completion remains available.
- **Three-pane layout** — Snacks Explorer on the left, editor in the center, and an integrated terminal at the bottom.
- **Explorer** — 25-column sidebar with `.exe`, `.out`, and `.txt` files excluded.
- **UI** — TokyoNight theme with transparency enabled and the winbar disabled.
- **Keybindings** — Familiar shortcuts for editing, searching, buffer navigation, and window management.
- **No dashboard** — Opens directly into the working environment.

## Keybindings

| Shortcut | Action |
|---|---|
| `Alt + W/A/S/D` | Navigate between windows |
| `Ctrl + B` | Toggle Explorer |
| `Ctrl + P` | Find files |
| `Ctrl + /` | Toggle terminal |
| `Ctrl + Left/Right` | Switch buffers |
| `Alt + Up/Down` | Move lines or selections |
| `Ctrl + C/V/X` | Copy, paste, cut |
| `Ctrl + Z/Y` | Undo, redo |
| `Ctrl + A` | Select all |
| `Ctrl + F` | Find |
| `Ctrl + H` | Find and replace |
| `Ctrl + W` | Close current buffer |

Some shortcuts are mode-dependent.

## Installation

Clone the repository into your Neovim configuration directory:

```bash
git clone https://github.com/LinneaIX/nvim-config.git ~/.config/nvim
```

Open Neovim and let LazyVim install the required plugins:

```bash
nvim
```

## Compiler

I use GCC with C++23 for compiling and testing competitive programming solutions.

Add these helper functions to `~/.bashrc`:

```bash
build() {
  local base="${1%.cpp}"
  g++ -std=c++23 -O2 -Wall -Wextra -Wshadow -fsanitize=address,undefined "${base}.cpp" -o "${base}.out"
}

run() {
  local base="${1%.cpp}"
  g++ -std=c++23 -O2 -Wall -Wextra -Wshadow -fsanitize=address,undefined "${base}.cpp" -o "${base}.out" && ./"${base}.out"
}
```

Reload the configuration:

```bash
source ~/.bashrc
```

**Usage:**

Both commands accept filenames with or without the `.cpp` extension.

```bash
# Compile only
build main
build main.cpp

# Compile and execute immediately
run main
run main.cpp
```

Both `build main` and `build main.cpp` compile `main.cpp` into `main.out`.

Similarly, `run main` and `run main.cpp` compile and execute the program immediately, provided compilation succeeds.

**Compiler flags:**

- `-std=c++23` — Enable C++23.
- `-O2` — Optimization level 2.
- `-Wall -Wextra -Wshadow` — Enable additional compiler warnings.
- `-fsanitize=address,undefined` — Enable AddressSanitizer and UndefinedBehaviorSanitizer for debugging.

## Structure

```text
~/.config/nvim/
├── init.lua
├── lazyvim.json
├── lazy-lock.json
└── lua/
    ├── config/
    └── plugins/
```

## Notes

This configuration is tailored to my own workflow, so some keybindings and plugin choices may not suit everyone.

Feel free to fork it and make changes to fit your setup.

## License

[Apache License 2.0](LICENSE)
