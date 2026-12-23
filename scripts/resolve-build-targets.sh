#!/usr/bin/env bash
# Resolve which targets a build workflow may schedule, and on which runner.
#
# This is the runner-availability gate. A job pinned to a label no runner
# carries does not fail: it queues until GitHub gives up, holding the
# concurrency group while the workflow looks "running". The set of targets is
# therefore configuration (the repository variable APOSTATE_BUILD_TARGETS)
# rather than something baked into the workflow. The default is every target
# that has both build args and a Blacksmith runner label below.
#
# Reads:
#   REQUESTED_TARGETS   comma-separated override (workflow_dispatch input)
#   CONFIGURED_TARGETS  comma-separated repository variable
# Writes GitHub Actions step outputs on stdout:
#   targets=<comma-separated>
#   matrix=<compact JSON for strategy.matrix>
source "$(dirname "$0")/lib.sh"

python3 - "$REPO_ROOT" <<'PY'
import json, os, pathlib, sys

root = pathlib.Path(sys.argv[1])
raw = (os.environ.get("REQUESTED_TARGETS") or "").strip()
if not raw:
    raw = (os.environ.get("CONFIGURED_TARGETS") or "").strip()
# Windows-only release target. Other Chromium GN target files may remain in the source tree,
# but the product build/release workflows deliberately expose Windows x64 only.
runner_labels = {
    "windows-x64": ["warp-windows-2025-x64-32x"],
}

if not raw:
    raw = "windows-x64"

targets: list[str] = []
for piece in raw.split(","):
    target = piece.strip()
    if not target or target in targets:
        continue
    if not (root / "build/args" / f"{target}.gn").is_file():
        raise SystemExit(f"unknown build target {target!r}: no build/args/{target}.gn")
    if target not in runner_labels:
        raise SystemExit(f"no runner is registered for {target}")
    targets.append(target)
if not targets:
    raise SystemExit("no build targets resolved")

also = {}
include = []
for target in targets:
    if any(target in also.get(other, []) for other in targets):
        continue
    include.append({
        "also_targets": ",".join(t for t in also.get(target, []) if t in targets),
        "runner_labels": json.dumps(
            runner_labels[target],
            separators=(",", ":"),
        ),
        "target": target,
    })
print("targets=" + ",".join(targets))
print("matrix=" + json.dumps({"include": include}, sort_keys=True, separators=(",", ":")))
PY
