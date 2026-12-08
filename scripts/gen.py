import json
import subprocess
from pathlib import Path

ROOT = Path.cwd()

def get_compile_lines():
    # capture dry-run output
    out = subprocess.check_output("make -n", shell=True, text=True)
    return [l for l in out.splitlines() if "armclang" in l and " -c " in l]

def extract_file(cmd):
    parts = cmd.split()
    for i, p in enumerate(parts):
        if p == "-c" and i + 1 < len(parts):
            return parts[i + 1]
    return None

def main():
    entries = []

    for cmd in get_compile_lines():
        file = extract_file(cmd)
        if not file:
            continue

        entries.append({
            "directory": str(ROOT),
            "command": cmd,
            "file": str(ROOT / file)
        })

    Path("compile_commands.json").write_text(
        json.dumps(entries, indent=2)
    )

    print(f"Generated {len(entries)} entries")

if __name__ == "__main__":
    main()
