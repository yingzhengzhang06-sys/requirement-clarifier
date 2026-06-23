# Changelog · requirement-clarifier

All notable changes to this skill are documented in this file. Format follows [Keep a Changelog](https://keepachangelog.com/) and the project adheres to [Semantic Versioning](https://semver.org/).

---

## [3.0.0] - 2026-06-23 — Public release (early waiver)

### Why this version exists

This is the first public release. The skill has been in private use since 2026-06-13 (v2.2 re-org), with a 90/100 score on the Luban nine-dimension rubric including 3 independent-agent live replays and 1 cross-mode serial test.

**Early-release waiver (explicit)**: This v3.0.0 is published on private-use **day 10** (2026-06-23), 4 days earlier than the 14-day threshold the v2.1 polish report set as the release bar. The author explicitly waived the 4-day gap. Rationale recorded in this CHANGELOG for Git-blame transparency.

The v3.0.0 release is **not** a feature change — it is a **packaging change**. The Chinese `README.md` is preserved as the primary entry; this English `README.en.md` is added for non-Chinese readers. The skill content (SKILL.md, sub-modes, references, examples) is **unchanged from v2.1**.

### Added
- `README.en.md` — English version of the public README, with 4 sample outputs (growme / change / improve / suite overview)
- `CHANGELOG.md` — This file
- `上架申请模板/` — Application templates for ClawHub / skills.sh / AgentSkill.work (not part of the runtime, only for publisher's use)
- `00-发布就绪清单.md` — Pre-publish checklist (12 items)
- `PUSH_COMMANDS.md` — Step-by-step push commands for the author (10 steps + 3 rollback plans)

### Unchanged from v2.1
- All SKILL.md files (router + 3 sub-modes, 702 lines total)
- 12 references subfiles
- 3 anti-pattern examples
- 4 showcase assets (including vhs 0.11 fault-tolerance records)
- `test-prompts.json` (8 live test samples)
- `LICENSE` (MIT)
- `.claude-plugin/marketplace.json`

### Known issues
- ❌ Real showcase GIF is missing — `assets/diagnose-vhs.sh` records the vhs 0.11 + ttyd 1.7.7 compatibility fault; the recording script (`demo.tape`) is in place for future re-recording
- ❌ Live user replay (not agent simulation) not yet completed — pending v3.0.1

---

## [2.1.0] - 2026-06-15 — Luban polishing v2.1

### Added
- `growme-mode/SKILL.md` line 35: "priority" → "must" (block lazy excuses + add round rhythm)
- `change-mode/SKILL.md` Step 4: "legal exception" section (e.g. meeting type tasks routing note)
- `assets/demo.tape` — corrected vhs 0.11 syntax (relative path + TokyoNight theme)
- `assets/demo.sh` — 3-mode live replay text (30-second showcase data source)
- `assets/showcase-status.md` — vhs fault honest record + repro commands
- `assets/diagnose-vhs.sh` — vhs compatibility diagnostic (reusable for any future vhs recording task)

### Improved
- 9-dimension rubric: 36 (v1) → 77 (v2.0) → **90 (v2.1, +13 from real measurements)**
- Independent-agent real-replay score 0 → 18 (largest gain, in the 23-weight 实测表现 dimension)
- F1-F5 failure mode systematization
- F1-F3 cross-mode (X1-X3) coverage

---

## [2.0.0] - 2026-06-14 — Luban polishing v2.0 (套件 形态)

### Changed
- **Single SKILL.md → Suite form**: 1 router + 3 sub-skill SKILL.md + 12 references + 3 anti-pattern examples + 8 test-prompts
- Total file count: 7 → 27
- Total line count: 1,400 → 3,520

### Added
- README.md (house-style 10 sections)
- LICENSE (MIT)
- marketplace.json (plugin dual channel)
- test-prompts.json (8 samples)
- 12 references subfiles (4 in each sub-mode)
- 3 anti-pattern examples (fake-clarification / fake-triage / fake-improve)
- SKILL.md size budget: router ≤ 200 lines, sub-skill ≤ 250 lines, references on-demand

---

## [1.0.0] - 2026-06-13 — Initial public form

### Added
- Single `requirement-clarifier/SKILL.md` (~94 lines, private main version)
- Frontmatter with 4 trigger categories

### Notes
- This is the first polished version in the 鲁班 workshop
- Not yet polished by Luban; lived as a private main library entry

---

## Version naming convention

- **Major (X.0.0)**: Public release milestone, breaking routing contract, or packaging change
- **Minor (X.Y.0)**: Sub-skill addition, F-mode addition, references expansion
- **Patch (X.Y.Z)**: Doc typo fix, link fix, anti-pattern sample addition

Public release: v3.0.0 (next public after Luban 90/100 score is held and 14+ days private use is met)
