"""Report workflow state without printing Riela event or process contents."""

import argparse
from pathlib import Path
import subprocess
import time


def state(run: Path, processes: list[str]) -> str:
    try:
        code = int((run / "exit").read_text().strip())
    except FileNotFoundError:
        pass
    except ValueError:
        return "invalid-exit"
    else:
        return "finished (exit 0)" if code == 0 else f"failed (exit {code})"

    session_arg = f" --session-store {run / 'sessions'} "
    if any(session_arg in f"{command} " for command in processes):
        return "running"
    return "stopped (no exit recorded)" if run.is_dir() else "missing"


def is_riela_run(command: str) -> bool:
    executable, _, args = command.lstrip().partition(" ")
    return Path(executable).name == "riela" and args.startswith("workflow run ")


def statuses(runs: list[Path]) -> list[str]:
    process_list = subprocess.check_output(["ps", "-Ao", "command="], text=True)
    processes = [line for line in process_list.splitlines() if is_riela_run(line)]
    return [state(run, processes) for run in runs]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("run", nargs="+", type=Path, help="Riela run directory")
    parser.add_argument(
        "--wait-seconds", type=int, default=0, metavar="SECONDS",
        help="wait up to 55 seconds for any listed run to exit",
    )
    args = parser.parse_args()
    if not 0 <= args.wait_seconds <= 55:
        parser.error("--wait-seconds must be between 0 and 55")
    runs = [path.resolve() for path in args.run]
    deadline = time.monotonic() + args.wait_seconds
    while True:
        results = statuses(runs)
        remaining = deadline - time.monotonic()
        if remaining <= 0 or any(result != "running" for result in results):
            break
        time.sleep(min(2, remaining))
    for run, result in zip(runs, results):
        print(f"{run.name}: {result}")


if __name__ == "__main__":
    main()
