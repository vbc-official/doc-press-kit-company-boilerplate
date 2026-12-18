#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="424"
SKILL_SLUG="doc-press-kit-company-boilerplate"
REPO_URL="https://github.com/vbc-official/doc-press-kit-company-boilerplate.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Company Facts & Metrics" "Legal/brand name, founding year, HQ location, leadership names, funding/customer stats (only verified figures)."
  printf '  - %s: %s\n' "Product & Positioning" "What the company builds, who uses it, and key differentiators in plain language."
  printf '  - %s: %s\n' "Spokesperson Bios" "Names, titles,pronouns (if provided), and verified career highlights for 1-3 executives."
  printf '  - %s: %s\n' "Media Assets & Contact" "Asset links/filenames (SVG/PNG logos, screenshots) and press contact email."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Modular 50-, 100-, and 200-word Company Boilerplates."
  printf '%s\n' "2. [ ] Structured Company Fact Sheet with dated metrics and Press Contact."
  printf '%s\n' "3. [ ] Third-person AP-style Executive Bios."
  printf '%s\n' "4. [ ] Media Asset Inventory & Brand Usage Note, scrubbed of promotional superlatives."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Write Modular Company Boilerplates (50 / 100 / 200 Words)"
  printf '   - %s\n' "Draft a 50-word micro-bio (for event listings), a 100-word standard press release boilerplate, and a 200-word extended overview."
  printf '   - %s\n' "Lead with what the company does, who it serves, and verifiable scale/milestones."
  printf '%s\n' "2. Build the One-Page Company Fact Sheet"
  printf '   - %s\n' "Create a clean structured table covering: Founded, Headquarters, Founders/Leadership, Core Products, Key Milestones, Website, and Press Contact."
  printf '   - %s\n' "Ensure every metric includes an 'as of [Month Year]' date."
  printf '%s\n' "3. Draft Executive Bios in Third-Person AP Style"
  printf '   - %s\n' "Write 75-120 word third-person bios for key spokespersons highlighting current role, prior relevant roles, and domain expertise."
  printf '   - %s\n' "Remove puffery and unverified claims."
  printf '%s\n' "4. Catalog Brand & Visual Media Assets"
  printf '   - %s\n' "List downloadable assets with exact format, resolution, and usage rules (e.g., light/dark SVG logos, high-res PNG headshots, UI screenshots)."
  printf '   - %s\n' "Include a 3-bullet Brand Usage & Pronunciation Note if the company name is frequently misspelled or mispronounced."
  printf '%s\n' "5. Audit for Hype and Fact Consistency"
  printf '   - %s\n' "Purge unsubstantiated superlatives ('best-in-class', 'world's first' unless proven)."
  printf '   - %s\n' "Cross-check all dates, titles, and figures across the Fact Sheet, Bios, and Boilerplates."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Boilerplate Tiers: Exact 50-word (+/- 5), 100-word (+/- 10), and 200-word (+/- 15) versions."
  printf '  * %s\n' "Zero-Hype Rule: Replace 'industry-leading' with 'used by 1,200 engineering teams as of Q2 2026' (using verified stats only)."
  printf '  * %s\n' "Press Contact Block: Always include a dedicated press email and expected response window."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
