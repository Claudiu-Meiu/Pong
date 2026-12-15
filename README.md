# Pong

A simple Pong game written in **C** using [raylib](https://www.raylib.com/).

## Features

- Classic two-player Pong gameplay
- Written in C
- Powered by raylib 6.0
- Cross-platform build using GNU Make
- Supports Linux and Windows

## Demo

![Pong Demo](demo/pong_raylib_demo.gif)

## Controls

| Player | Up | Down |
| --- | --- | --- |
| Player 1 | `W` | `S` |
| Player 2 | `↑` | `↓` |

## Pre-built Releases

Pre-built executables for Windows and Linux are available here: **[Releases](https://github.com/Claudiu-Meiu/Pong/releases)**.

If you want to build the game yourself, follow the instructions below.

## Requirements

### Linux

You need:

- GCC
- GNU Make

### Windows

The provided Makefile is intended to be used with **w64devkit**.

You need:

1. **w64devkit**
2. A 64-bit environment

Make sure that `gcc` and `make` from w64devkit are available in your terminal.

### Raylib

The project includes the required **raylib 6.0** headers and libraries in `third-party/raylib/`.

The directory contains platform-specific libraries for Linux and Windows, as well as shared headers. No separate raylib installation is required.

## Building

Navigate to the root directory of the project:

```bash
cd Pong
```

Then run:

```bash
make
```

The Makefile will:

1. Find all `.c` files inside `src/`.
2. Compile the game using the appropriate raylib library for the current platform.
3. Create the required output directories.
4. Copy the contents of `resources/` to the output directory.
5. Copy the required runtime libraries.

The resulting executable will be located at:

- **Linux:** `bin/Pong/pong`
- **Windows:** `bin/Pong/pong.exe`

### Linux

Run the game with:

```bash
./bin/Pong/pong
```

### Windows

Run the game with:

```powershell
bin\Pong\pong.exe
```

## Cleaning

To remove the compiled game and copied resources:

```bash
make clean
```

This removes the entire `bin/` directory.


## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Acknowledgements

- **[raylib](https://github.com/raysan5/raylib)** – A simple and easy-to-use library for game development, used to create this project.
