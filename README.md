# Turnip

Turnip is a POSIX shell assignment submission, testing, and marking system. It
implements a small command-line workflow for creating assignments, accepting
student submissions, running tests, and calculating marks.

## Commands

| Command | Purpose |
| --- | --- |
| `turnip-add` | Create an assignment from a test archive |
| `turnip-submit` | Submit a file for an assignment |
| `turnip-summary` | List assignments and submission counts |
| `turnip-status` | Show all submissions made by a student |
| `turnip-fetch` | Print the contents of a submission |
| `turnip-test` | Run supplied autotests against a file |
| `turnip-mark` | Run marking tests against the latest submissions |
| `turnip-rm` | Remove an assignment |

## Requirements

- A POSIX-compatible environment
- `/bin/dash`
- Standard Unix utilities including `tar`, `grep`, `cmp`, `sed`, and `wc`

## Usage

All commands operate on a `.turnip` directory in the current working
directory. For example:

```sh
./turnip-add lab1 tests.tar
./turnip-submit lab1 z1234567 solution.sh
./turnip-status z1234567
./turnip-test lab1 solution.sh
./turnip-mark lab1
```

Test archives contain one directory per test. A test directory can provide
`arguments`, `stdin`, `stdout`, `stderr`, `exit_status`, and `options` files.
Tests containing a `marks` file are used by `turnip-mark`; the remaining tests
are used by `turnip-test`.

## Validation

The included `test0.sh` to `test9.sh` scripts exercise the command-line tools.
They were written for the UNSW COMP9044 course environment and use
`2041 fetch turnip` to retrieve additional fixtures.
