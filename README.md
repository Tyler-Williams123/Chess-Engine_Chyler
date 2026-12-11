# Chyler

A chess engine written from scratch in C.

This project was built to help learn C, search algorithms, and performance-oriented programming.

## Features

- Legal move generation
- Make / unmake moves
- Perft testing
- Position evaluation
- Minimax search
- Alpha-beta pruning
- Iterative deepening
- Move ordering
- Zobrist hashing
- Incremental evaluation updates

## Download

[**Download Chyler.exe**](https://github.com/Tyler-Williams123/Chess-Engine_Chyler/releases/latest/download/Chyler.exe) (64-bit Windows), or see [all releases](https://github.com/Tyler-Williams123/Chess-Engine_Chyler/releases).

## Running

Chyler is a command-line engine with no board of its own. Double-click `Chyler.exe`, or run it from a terminal, and type commands:

```bash
./Chyler.exe
```

### Using a Chess GUI

To play on a graphical board, add `Chyler.exe` as a UCI engine in a chess GUI. Set a **fixed time per move** or a **fixed depth**. Chyler does not yet support clock-based time controls (`wtime` / `btime`), so it will not move in those games.

### Supported UCI Commands

The engine supports a limited set of UCI commands, plus a custom `eval` command.

| Command | Description |
| --- | --- |
| `uci` | Identify the engine |
| `isready` | Check that the engine is ready |
| `ucinewgame` | Reset the board for a new game |
| `position startpos [moves ...]` | Set up the starting position, optionally followed by moves |
| `position fen <FEN> [moves ...]` | Set up a position from a FEN string, optionally followed by moves |
| `go depth <n>` | Search to a fixed depth (1 to 64) |
| `go movetime <ms>` | Search for a fixed time in milliseconds |
| `eval` | Print the evaluation of the current position, in whole pawns |
| `quit` | Exit the engine |

### Example

```text
position startpos moves e2e4 e7e5
go depth 6
```

The engine replies with `bestmove <move>`.

## Building from Source

Building currently requires Windows, with GCC and Make (for example through [MSYS2](https://www.msys2.org/)):

```bash
make
```

This creates `Chyler.exe`, which runs on any 64-bit x86 CPU.

## Future Improvements

- Clock-based time management (`wtime` / `btime`)
- Improved evaluation function
- Further search optimizations
- Readability refactoring

## Credits

- Piece-square tables taken from the Chess Programming Wiki's [Simplified Evaluation Function](https://www.chessprogramming.org/Simplified_Evaluation_Function).
