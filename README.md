# fkill

Interactive process killer for Bash terminals. `fkill` lists your running
processes with `fzf`, lets you select one or more entries, then sends the
selected PIDs to `kill`.

## Requirements

- Bash
- `fzf`
- Standard Linux tools: `ps`, `awk`, `kill`, `install`

## Install

```bash
git clone https://github.com/ikaganacar1/fkill.git
cd fkill
./install.sh
```

The installer copies `bin/fkill` to `~/.local/bin/fkill` by default.

To install somewhere else:

```bash
./install.sh --bin-dir ~/bin
```

Make sure the install directory is on your `PATH`.

## Usage

```bash
fkill       # select process(es), send SIGTERM
fkill -9    # send SIGKILL
fkill -HUP  # send SIGHUP
```

Inside `fzf`:

- Type to filter processes.
- Press `Tab` to select multiple processes.
- Press `Enter` to kill the selected process or processes.
- Press `Esc` to cancel.

`fkill` lists processes owned by the current user. It hides PID 1, itself, and
the shell that invoked it as a small safety guard.
