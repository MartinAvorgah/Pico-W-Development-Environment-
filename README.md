# Pico W Development Environment

My personal Raspberry Pi Pico W learning and experimentation workspace using Docker for a reproducible development environment.

## Quick Start

### Prerequisites
- Docker installed
- VS Code with Dev Containers extension

### Setup

1. Clone this repository:
```bash
   mkdir pico-learning
   git clone https://github.com/MartinAvorgah/Pico-W-Development-Environment-.git
   cd pico-learning
```

2. Build the Docker image:
```bash
   docker build -t pico-dev .
```

3. Open any project in VS Code:
example using the blink example 
```bash
   cd projects/blink
   code .
```

1. Click "Reopen in Container" when prompted

## Working with Projects

Inside the container, use the `bfm` command:
```bash
bfm              # Build, flash, and monitor
bfm build        # Just build
bfm flash        # Just flash (Pico in bootloader mode)
bfm monitor      # Just monitor (Ctrl+C to exit)
```
These are custom commands I created using a script file to help me with commands, instead of the long default ones. 
You can find the script in build-flash-monitor.sh

## Projects

- **blink/** - Basic LED blink example
- **oled_screen/** - SSD1309 I2C OLED Screen with the Pico

## Environment Details

- **Base:** Ubuntu 22.04
- **SDK:** Raspberry Pi Pico SDK with all submodules
- **Compiler:** ARM GCC (gcc-arm-none-eabi)
- **Tools:** picotool for flashing, cat for serial monitoring
- **Build System:** CMake + Make

## Adding New Projects

1. Create project folder in `projects/`
2. Copy `.devcontainer/` from an existing project and change the project name to match your new project name
3. Create your `main.c` and `CMakeLists.txt`
4. Open in VS Code and develop!

## Notes

This is my personal learning repository. For standalone, shareable projects, I create separate repositories with their own Docker setup.
