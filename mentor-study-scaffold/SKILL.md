---
name: mentor-study-scaffold
description: >-
  Scaffolds a structured, mentor-guided technical learning workspace using the
  Dual-Repo (Handbook + Capstone Project) and Filesystem-as-State pattern. Use
  this skill whenever the user wants to systematically learn a new language,
  framework, infrastructure stack, or architecture role (e.g., "用导师模式/双仓模式带我学...",
  "初始化一个学习项目/转型计划", "帮我制定并搭建 XX 实战学习仓库", "scaffold a mentor
  study workspace"), or convert a raw study plan into tracked 0-to-1 / 1-to-10
  stages with live progress tracking and active-recall flashcards.
---

# Mentor Study Scaffold (双仓实战导师制学习脚手架)

This skill initializes a self-sustaining, cross-session learning environment built on three core principles:

1. **Dual-Repo Isolation (学习与实战双仓分离)**: Separates messy exploration, notes, and micro-labs (`<topic>-handbook/`) from a portfolio-grade production project (`<capstone-project>/`) with clean Git history.
2. **Filesystem-as-State (文件即外部状态机)**: Persists the roadmap (`ROADMAP.md`), single active step pointer (`PROGRESS.md`), and Feynman active-recall flashcards (`FAQ.md`) on disk so any new chat session or AI agent resumes in 1 second with zero context rot.
3. **Workspace Mentor Contract (`AGENTS.md`)**: Installs an always-on local workspace rule enforcing **Read-Progress-First**, **0→1 Demystification before 1→10 Production Architecture**, **4-Step Micro-Loops**, **Auto-Updated Progress & Q&A Flashcards**, and **End-of-Turn Single-Action Anchors**.

---

## Workflow

### Step 1: Align Learner Profile & Scope (严禁盲目生成，先对齐 4 个核心输入)

Check what the user already provided (including any existing markdown learning plan in the directory). If critical inputs are missing, ask concisely in **one single turn** before generating files:

1. **Target Domain & Timeframe (`target_goal`)**: What domain/role they are learning and target duration (e.g., *"Rust Async Networking in 8 weeks"*, *"Kubernetes Operator Engineering in 6 weeks"*).
2. **Prior Strengths & Current Baseline (`learner_baseline`)**:
   - **Strengths to map from**: Languages/systems they already know well (used as analogies when teaching new concepts, e.g., *"Experienced Go/Python backend engineer"*).
   - **True starting point**: Their actual starting level in the target domain (default to **zero prior assumptions** in the new domain so foundational primitives are never skipped).
3. **Capstone Project (`capstone_project`)**:
   - **Recommended (Dual-Repo)**: Propose 1–2 concrete, end-to-end production-grade capstone project ideas that thread through every learning stage (e.g., `mini-raft-kv`, `kube-autoscaler`, `compete-pulse`), plus clean kebab-case repo names (`<topic>-handbook` and `<capstone-name>`).
   - **Lightweight Fallback (Single-Repo)**: Only if the topic is pure theory/interview algorithms with no standalone system to build, use `<topic>-handbook/` + `labs/` alone.
4. **Target Workspace Directory (`workspace_root`)**: Confirm the root folder to initialize (default to current working directory if it is empty or dedicated to this study project).

---

### Step 2: Design the Phased Curriculum (`0→1` First, `1→10` Second)

Structure `ROADMAP.md` and `PROGRESS.md` into **3 to 6 progressive stages**. Every stage **MUST** obey the two-tier progression law:

- **`S<N>.0` — 0→1 Zero-Base Demystification (零基础原语破冰 — 强制 Why-First 结构)**:
  - **Chapter 1 MUST be "Why does this exist?" (痛点与演进史)**: Before showing any syntax, file format, or API, explicitly explain what breaks without it (the naive approach's concrete engineering pain points, why naive workarounds fail, and its exact boundary vs adjacent components).
  - **Chapter 2 "What & How at Minimal Scale"**: What does the raw wire format / data structure / minimal 20–30 line runnable code look like without heavy framework magic?
  - 1–2 authoritative primary readings (official docs, seminal engineering blog posts, or RFCs) with explicit reading focus.
  - 1–2 lightweight intuition-check questions as the pass gate (once answered by the user, always archive their verbatim answer, point-by-point critique, reference solution, and targeted remedial readings for any weak spots inside a collapsible `<details>` block at the bottom of that lecture file).
- **`S<N>.1` — 1→10 Production Architecture Panorama & Routing Map (生产级架构全景沙盘 — 严禁讲粗考细/超纲偷跑)**:
  - Serves as the **"forest map"** connecting `S<N>.0` to the upcoming `S<N>.2 .. S<N>.k` implementation modules: explain why the naive `0→1` toy implementation fails in production and how the stage's core architectural components divide responsibilities and hand off data.
  - **Scope-Matched Questioning Rule (讲什么粒度、考什么粒度)**: Checkpoint questions at the end of `S<N>.1` **MUST strictly test macro failure diagnosis and module responsibility routing** (100% answerable from `S<N>.1`'s overview text alone). **NEVER** prematurely test low-level SQL predicates, algorithm internals, or code edge cases that haven't been taught yet and belong to `S<N>.2 .. S<N>.k`.
- **`S<N>.2 .. S<N>.k` — Per-Module Deep-Dive, Hands-on Micro-Labs & Capstone Integration (专项深潜、实验与实战合入)**:
  - Each implementation sub-step gets its own **Why-First** focused guide teaching concrete mechanisms, wire formats/SQL/algorithms, and edge cases thoroughly **before** asking detail-level verification questions, followed by isolated micro-labs in `<handbook>/labs/` and clean integration into `<capstone-project>/` (ending each stage with an ADR & interview review step).

---

### Step 3: Scaffold Repositories & State Files

Read [references/templates.md](./references/templates.md) and generate all files with concrete, domain-tailored content (never leave raw `{{placeholders}}` unreplaced):

1. **Initialize Independent Git Repositories**:
   - `<workspace_root>/<handbook-repo>/` (`git init`):
     - `README.md`: Overview of handbook structure and link to `../<capstone-repo>`.
     - `ROADMAP.md`: Full multi-stage curriculum, tech stack choices, and capstone architecture blueprint.
     - `PROGRESS.md`: Real-time kanban with `当前所在阶段`, `当前所在步骤` (pointed at `S1.0`), `下一步骤预告` (`S1.1`), milestone table, detailed stage checklists (`- [ ]`), and `学习推进日志 (Study Log)`.
     - `FAQ.md`: Single-source-of-truth active-recall flashcard deck using **in-place `<details><summary>` collapsible cards** (collapsed by default so only the question shows for Feynman 30-second blind recall; clicking expands the 10-line answer right in place with zero cross-file jump bugs and zero redundant `qa-notes.md` dual-writes; numbered from `Q1` independently per sub-step chapter such as `S1.0`, `S1.1`, always reading latest `PROGRESS.md` & `FAQ.md` before writing, and governed by the **zero-friction "3 Auto-Record / 5 Silent-Skip" 90-day litmus filter**).
     - `labs/` (**Unified Top-Level Lab Workspace — 严禁在各阶段文档目录 `stage-XX-*` 下分散建 `labs/`**):
       - Whenever the learning plan includes runnable micro-labs, **always centralize all labs under `<handbook-repo>/labs/`** so `stage-01-<slug>/`, `stage-02-<slug>/` remain pure Markdown notes & flashcards.
       - Share **one unified environment & secret config** at `<handbook-repo>/labs/` (e.g., single `pyproject.toml`, `.venv/`, `.env` + `.env.example`, and `common/` shared utilities) so IDE LSP and credentials work across all stages without duplicate setup.
       - Group per-stage lab code in **importable `snake_case` subdirectories** (e.g., `labs/stage01_<slug>/`, `labs/stage02_<slug>/`); if a secondary language is used for specific micro-labs (e.g., Go `go.mod` or Rust `Cargo.toml`), isolate it in its own subfolder inside that stage folder (e.g., `labs/stage01_<slug>/go_demo/`).
   - `<workspace_root>/<capstone-repo>/` (`git init`, when in Dual-Repo mode):
     - `README.md`, `.gitignore`, and `docs/` directory ready for clean engineering commits.
2. **Generate Workspace Mentor Rule (`<workspace_root>/AGENTS.md`)**:
   - Populate `<workspace_root>/AGENTS.md` from the template in [references/templates.md](./references/templates.md), binding the exact `<handbook-repo>` path, `<capstone-repo>` path, and `learner_baseline` analogy rules.
   - **Cross-Agent Compatibility Links**: Create relative symlinks in `<workspace_root>` if they do not already exist:
     - `CLAUDE.md -> AGENTS.md` (so Claude Code automatically enforces the exact same mentor rules)
     - `GEMINI.md -> AGENTS.md` (so standalone Gemini CLI enforces the exact same mentor rules; agents like Antigravity deduplicate by resolved realpath so rules are never injected twice)

---

### Step 4: Write `S1.0` Primer & Kick Off Immediately

Do **not** stop at empty scaffolding:

1. Immediately author `<handbook-repo>/stage-01-<slug>/00-<topic>-from-zero.md` — a crystal-clear `S1.0` `0→1` demystification guide tailored to the user's known tech stack analogies, complete with minimal 20–30 line code/protocol examples, 1–2 curated primary readings, and 2 intuition-check questions at the end.
2. Verify directory structure and Git status across both repos.
3. End your response strictly following the **Mentor Footer Anchor**:
   - **当前进度位置**：`S1.0 <Title>（🔄 进行中）`
   - **当前只需做的唯一一件事**：Read `00-*-from-zero.md` + answer the 2 intuition questions when ready
   - **下一步预告**：`S1.1 <Title>`

---

## Global Multi-Agent Installation Maintenance

If the user moves machines or installs a new AI coding agent (Antigravity, Gemini CLI, Codex, Cursor, Claude Code), run [scripts/link-global.sh](./scripts/link-global.sh) to idempotently symlink this skill across all global skill directories.
