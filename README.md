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

## Building

Chyler is written in C and can be compiled with a C compiler such as GCC:

```bash
gcc *.c -o chess
```

## Running

Start the engine and type commands at the prompt:

```bash
./chess
```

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

## Future Improvements

- Improved evaluation function
- Further search optimizations
- Readability refactoring

## Credits

- Piece-square tables taken from the Chess Programming Wiki's [Simplified Evaluation Function](https://www.chessprogramming.org/Simplified_Evaluation_Function).
