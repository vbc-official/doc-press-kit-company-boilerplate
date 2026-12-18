#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
