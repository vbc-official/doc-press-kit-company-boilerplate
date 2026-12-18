#!/usr/bin/env python3
"""Python runner and input validator for doc-press-kit-company-boilerplate."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "424",
  "slug": "doc-press-kit-company-boilerplate",
  "title": "Assembling Media Press Kits, Fact Sheets, and Company Boilerplates",
  "description": "Assembles journalist-ready media press kits, company fact sheets, executive bios, and standardized 50/100/200-word boilerplates using objective, hype-free AP-style prose.",
  "category": "Technical & Business Writing",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Company Facts & Metrics",
      "detail": "Legal/brand name, founding year, HQ location, leadership names, funding/customer stats (only verified figures)."
    },
    {
      "field": "Product & Positioning",
      "detail": "What the company builds, who uses it, and key differentiators in plain language."
    },
    {
      "field": "Spokesperson Bios",
      "detail": "Names, titles,pronouns (if provided), and verified career highlights for 1-3 executives."
    },
    {
      "field": "Media Assets & Contact",
      "detail": "Asset links/filenames (SVG/PNG logos, screenshots) and press contact email."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Write Modular Company Boilerplates (50 / 100 / 200 Words)",
      "actions": [
        "Draft a 50-word micro-bio (for event listings), a 100-word standard press release boilerplate, and a 200-word extended overview.",
        "Lead with what the company does, who it serves, and verifiable scale/milestones."
      ]
    },
    {
      "stepTitle": "Build the One-Page Company Fact Sheet",
      "actions": [
        "Create a clean structured table covering: Founded, Headquarters, Founders/Leadership, Core Products, Key Milestones, Website, and Press Contact.",
        "Ensure every metric includes an 'as of [Month Year]' date."
      ]
    },
    {
      "stepTitle": "Draft Executive Bios in Third-Person AP Style",
      "actions": [
        "Write 75-120 word third-person bios for key spokespersons highlighting current role, prior relevant roles, and domain expertise.",
        "Remove puffery and unverified claims."
      ]
    },
    {
      "stepTitle": "Catalog Brand & Visual Media Assets",
      "actions": [
        "List downloadable assets with exact format, resolution, and usage rules (e.g., light/dark SVG logos, high-res PNG headshots, UI screenshots).",
        "Include a 3-bullet Brand Usage & Pronunciation Note if the company name is frequently misspelled or mispronounced."
      ]
    },
    {
      "stepTitle": "Audit for Hype and Fact Consistency",
      "actions": [
        "Purge unsubstantiated superlatives ('best-in-class', 'world's first' unless proven).",
        "Cross-check all dates, titles, and figures across the Fact Sheet, Bios, and Boilerplates."
      ]
    }
  ],
  "rules": [
    "Boilerplate Tiers: Exact 50-word (+/- 5), 100-word (+/- 10), and 200-word (+/- 15) versions.",
    "Zero-Hype Rule: Replace 'industry-leading' with 'used by 1,200 engineering teams as of Q2 2026' (using verified stats only).",
    "Press Contact Block: Always include a dedicated press email and expected response window."
  ],
  "pitfalls": [
    "Stuffing boilerplates with buzzwords that journalists immediately delete.",
    "Providing low-resolution screenshots or only a dark-background logo.",
    "Using un-dated metrics ('over 1M users') that become stale within months."
  ],
  "checklist": [
    "Modular 50-, 100-, and 200-word Company Boilerplates.",
    "Structured Company Fact Sheet with dated metrics and Press Contact.",
    "Third-person AP-style Executive Bios.",
    "Media Asset Inventory & Brand Usage Note, scrubbed of promotional superlatives."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
