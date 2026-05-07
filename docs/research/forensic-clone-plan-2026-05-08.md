# Forensic Clone Plan

Date: 2026-05-08
Status: active

## Goal
Reconstruct the supplied Bird Tracker Access database as exactly as possible, including:
- table names
- field names
- field ordering
- likely data types
- keys and indexes
- table relationships
- archive/supporting tables

This repository is intentionally separate from the current `bird-breeding-app` so the live rebuild path is preserved.

## Source files
- `docs/source-database/BirdTracker.mdb`
- `docs/source-database/real-records-copy.mdb`
- `docs/source-database/BirdTracker.strings.txt`

## Work stages
1. inventory both MDB files
2. extract every recoverable object name
3. recover table/field candidates from raw strings and any available MDB tooling
4. map relationship clues from `MSysRelationships`, labels, indexes, and repeated field groups
5. write an exact-schema candidate document
6. convert that into SQL DDL for a clone database
7. validate against all known evidence before using it for a new rebuild

## Constraints
- current environment may not have full Access-aware tooling
- exact relationship extraction may require additional MDB tooling or a Windows/Access export later
- until proper schema extraction is available, every inferred field/type must be marked as confirmed or inferred

## Deliverables
- object inventory
- schema candidate by table
- relationship map
- clone SQL draft
- confidence notes per table
