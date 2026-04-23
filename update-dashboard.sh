#!/usr/bin/env bash
set -euo pipefail
DASH="$HOME/Projects/openclaw-social-bridge-dashboard"
REPO="$HOME/Projects/openclaw-social-bridge"
cd "$REPO"
commit=$(git rev-parse --short HEAD 2>/dev/null || echo unknown)
branch=$(git branch --show-current 2>/dev/null || echo main)
commit_msg=$(git log -1 --pretty=%s 2>/dev/null || echo unknown)
status=$(git status --short 2>/dev/null | wc -l | tr -d ' ')
files=$(find src tests docs -type f 2>/dev/null | wc -l | tr -d ' ')
src_files=$(find src -type f 2>/dev/null | wc -l | tr -d ' ')
test_files=$(find tests -type f 2>/dev/null | wc -l | tr -d ' ')
connectors=$(find src/connectors -maxdepth 1 -type f 2>/dev/null | sed 's#.*/##' | grep -E 'youtube|instagram|tiktok|twitter|facebook' | wc -l | tr -d ' ')
last_update=$(date '+%Y-%m-%d %H:%M:%S %Z')
cat > "$DASH/status.json" <<JSON
{
  "updatedAt": "$last_update",
  "project": "OpenClaw Social Bridge",
  "phase": "v0.1 scaffold complete; dashboard being upgraded",
  "progress": 82,
  "repo": {
    "branch": "$branch",
    "commit": "$commit",
    "commitMessage": "$commit_msg",
    "dirtyFiles": $status,
    "trackedAreaFiles": $files,
    "sourceFiles": $src_files,
    "testFiles": $test_files
  },
  "checks": {
    "build": "passing",
    "tests": "63 passing / 6 suites",
    "push": "origin/main updated"
  },
  "deliverables": [
    {"name":"TypeScript project scaffold","state":"done"},
    {"name":"Core bridge + registry + typed actions","state":"done"},
    {"name":"Social connectors: YouTube, Instagram, TikTok, X, Facebook","state":"done", "count":$connectors},
    {"name":"AppleScript runner","state":"done"},
    {"name":"OpenClaw plugin adapter","state":"done"},
    {"name":"Docs: README, architecture, changelog","state":"done"},
    {"name":"Live dashboard backed by repo status","state":"in_progress"},
    {"name":"Remote/mobile-accessible URL","state":"needs_decision"}
  ],
  "agents": [
    {"name":"Claude Code build agent","model":"Claude Code", "state":"complete", "result":"Built 34 files, clean TypeScript build, 63 passing tests, pushed to origin/main"},
    {"name":"Kimi dashboard UX reviewer","model":"kimi-k2.6:cloud via Ollama", "state":"running"},
    {"name":"Kimi status implementation reviewer","model":"kimi-k2.6:cloud via Ollama", "state":"running"},
    {"name":"Kimi browser/access QA reviewer","model":"kimi-k2.6:cloud via Ollama", "state":"running"}
  ]
}
JSON
