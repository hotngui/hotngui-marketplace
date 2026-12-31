#!/bin/bash
# Runs the audits in this folder, each one three times, four at once. Results stay on this Mac, in results/ next to this script.
#
#   bash run.sh                             all cases
#   bash run.sh --case replace-empty-view   one case
#   bash run.sh --runs 1                    quick look
#   bash run.sh --ablation with-without     also without the skill, to see what it adds
#
# Other options: claude plugin eval --help. EVAL_MODEL picks the model; compare results of the same model only.

# The skill's folder is the target: the runner takes a folder with a SKILL.md, but no evals below a plugin's skills/.
cd "$(dirname "$0")/.." || exit 1
# --scaffold runs the scaffold.sh of each case as you, outside the sandbox: they only copy fixtures/.
exec claude plugin eval . --trust-plugin --scaffold --no-publish --ablation none --concurrency 4 \
    --model "${EVAL_MODEL:-claude-sonnet-5-6}" "$@" --allow-tools Bash Write Edit
