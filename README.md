# Assembling Media Press Kits, Fact Sheets, and Company Boilerplates (Chuẩn bị Press Kit truyền thông, Fact Sheet và Boilerplate công ty)

> **Category / Danh mục:** Technical & Business Writing | **Repository:** `vbc-official/doc-press-kit-company-boilerplate` | **License:** MIT

- **EN:** Assembles journalist-ready media press kits, company fact sheets, executive bios, and standardized 50/100/200-word boilerplates using objective, hype-free AP-style prose.
- **VI:** **Chuẩn bị Press Kit truyền thông, Fact Sheet và Boilerplate công ty** - Tổng hợp bộ tài liệu báo chí chuẩn nhà báo gồm fact sheet công ty, tiểu sử lãnh đạo và đoạn giới thiệu chuẩn 50/100/200 từ theo văn phong khách quan chuẩn AP.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Assembling Media Press Kits, Fact Sheets, and Company Boilerplates** (**Chuẩn bị Press Kit truyền thông, Fact Sheet và Boilerplate công ty**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Preparing a press kit for a product launch, funding announcement, or company rebrand.
- Standardizing company boilerplates, founder bios, and key stats for media, partners, and conference organizers.
- Replacing promotional ad copy with crisp, verifiable facts journalists can quote directly.

**Sample Prompts (EN / VI):**
- *"Use `doc-press-kit-company-boilerplate` to execute Assembling Media Press Kits, Fact Sheets, and Company Boilerplates for my current project."*
- *"Áp dụng skill `doc-press-kit-company-boilerplate` (Chuẩn bị Press Kit truyền thông, Fact Sheet và Boilerplate công ty) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Assembling Media Press Kits, Fact Sheets, and Company Boilerplates."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Journalist-ready objectivity: strip superlatives ('revolutionary', 'leading', 'game-changing') in favor of verifiable facts, dates, and numbers.
- Modular lengths: provide exact 50-word, 100-word, and 200-word company boilerplates so editors can drop them straight into articles.
- Self-serve asset index: organize logos, headshots, product screenshots, and media contact info in one clear inventory.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Company Facts & Metrics** | Legal/brand name, founding year, HQ location, leadership names, funding/customer stats (only verified figures). |
| **Product & Positioning** | What the company builds, who uses it, and key differentiators in plain language. |
| **Spokesperson Bios** | Names, titles,pronouns (if provided), and verified career highlights for 1-3 executives. |
| **Media Assets & Contact** | Asset links/filenames (SVG/PNG logos, screenshots) and press contact email. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Company Facts & Metrics": "<Legal/brand name, founding year, HQ location, le>",
  "Product & Positioning": "<What the company builds, who uses it, and key di>",
  "Spokesperson Bios": "<Names, titles,pronouns (if provided), and verifi>",
  "Media Assets & Contact": "<Asset links/filenames (SVG/PNG logos, screenshot>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Write Modular Company Boilerplates (50 / 100 / 200 Words)
  - Draft a 50-word micro-bio (for event listings), a 100-word standard press release boilerplate, and a 200-word extended overview.
  - Lead with what the company does, who it serves, and verifiable scale/milestones.

### Step 2: Build the One-Page Company Fact Sheet
  - Create a clean structured table covering: Founded, Headquarters, Founders/Leadership, Core Products, Key Milestones, Website, and Press Contact.
  - Ensure every metric includes an 'as of [Month Year]' date.

### Step 3: Draft Executive Bios in Third-Person AP Style
  - Write 75-120 word third-person bios for key spokespersons highlighting current role, prior relevant roles, and domain expertise.
  - Remove puffery and unverified claims.

### Step 4: Catalog Brand & Visual Media Assets
  - List downloadable assets with exact format, resolution, and usage rules (e.g., light/dark SVG logos, high-res PNG headshots, UI screenshots).
  - Include a 3-bullet Brand Usage & Pronunciation Note if the company name is frequently misspelled or mispronounced.

### Step 5: Audit for Hype and Fact Consistency
  - Purge unsubstantiated superlatives ('best-in-class', 'world's first' unless proven).
  - Cross-check all dates, titles, and figures across the Fact Sheet, Bios, and Boilerplates.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Boilerplate Tiers: Exact 50-word (+/- 5), 100-word (+/- 10), and 200-word (+/- 15) versions.
- Zero-Hype Rule: Replace 'industry-leading' with 'used by 1,200 engineering teams as of Q2 2026' (using verified stats only).
- Press Contact Block: Always include a dedicated press email and expected response window.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Stuffing boilerplates with buzzwords that journalists immediately delete.
- [!] Providing low-resolution screenshots or only a dark-background logo.
- [!] Using un-dated metrics ('over 1M users') that become stale within months.

### Verification Checklist
- [ ] Modular 50-, 100-, and 200-word Company Boilerplates.
- [ ] Structured Company Fact Sheet with dated metrics and Press Contact.
- [ ] Third-person AP-style Executive Bios.
- [ ] Media Asset Inventory & Brand Usage Note, scrubbed of promotional superlatives.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/doc-press-kit-company-boilerplate.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\doc-press-kit-company-boilerplate` (Windows) or `~/.gemini/config/plugins/doc-press-kit-company-boilerplate` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/doc-press-kit-company-boilerplate/` into `.agents/skills/doc-press-kit-company-boilerplate` or `.claude/skills/doc-press-kit-company-boilerplate`.

### Repository Layout / Cấu trúc tệp
```text
doc-press-kit-company-boilerplate/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/doc-press-kit-company-boilerplate/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
