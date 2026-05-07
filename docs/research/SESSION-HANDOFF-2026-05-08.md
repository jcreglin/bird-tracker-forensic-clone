# Session Handoff

Date: 2026-05-08
Purpose: durable continuation note so the forensic MDB clone work can resume without Jason needing to restate context.

## Repositories

### Current app repo, preserved separately
- GitHub: `https://github.com/jcreglin/bird-breeding-app`
- Local: `/data/.openclaw/workspace/bird-breeding-app`
- This repo should stay intact while the forensic clone happens separately.

### New forensic clone repo
- GitHub: `https://github.com/jcreglin/bird-tracker-forensic-clone`
- Local: `/data/.openclaw/workspace/bird-tracker-forensic-clone`
- Baseline commit: `bbf42b5` — `Initialize forensic clone workspace`

## User decision that changed the plan
Jason explicitly said:
- only the **latest** Access database file matters now
- it is okay, and desired, to populate the rebuilt database with the **real data from that latest MDB**

This means the source of truth is now:
- `docs/source-database/real-records-copy.mdb`

The older `BirdTracker.mdb` can remain as supporting reference, but it is no longer the main schema target.

## Goal
Do the forensic path, not the approximate rebuild path:
1. inspect `real-records-copy.mdb`
2. recover exact tables
3. recover exact fields
4. recover exact relationships and indexes as far as possible
5. build a clone database from that structure
6. populate it with the real data from the MDB

## Important distinction
Do **not** keep mixing this up with the current app refactor.
The current app can continue later, but the immediate task is the clean-room Access clone.

## What is already in the forensic repo
- `docs/source-database/real-records-copy.mdb`
- `docs/source-database/BirdTracker.mdb`
- `docs/source-database/BirdTracker.strings.txt`
- reconstruction docs copied from the app repo
- `docs/research/forensic-clone-plan-2026-05-08.md`
- `scripts/inventory_mdb.sh`

## Current known blocker
Proper MDB extraction tooling is still missing.

### Attempted
- checked for `mdb-tables`, `mdb-schema`, `mdb-export` -> not installed
- elevated `apt-get install mdbtools` was blocked in the Discord session
- tried `brew install mdbtools`
- Homebrew began building dependencies from source, then the process was terminated with SIGTERM before completion

### Meaning
The next session should not assume the tooling is installed.
First task is still: get `mdbtools` or equivalent working.

## Recommended next actions
1. retry installation with a better approach for `mdbtools`
2. once installed, run against `docs/source-database/real-records-copy.mdb`:
   - `mdb-tables -1`
   - `mdb-schema`
   - `mdb-export` table by table
3. save outputs under `output/`
4. write a confirmed schema inventory doc from those outputs
5. draft the exact clone SQL from the extracted schema

## User expectation
Jason explicitly said memory is nearly full and asked that everything needed to continue be saved so he does not have to coach the next pass through it again.

So the next session should resume from this file and proceed directly with tooling + extraction.
