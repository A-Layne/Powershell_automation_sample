# Duplicate File Detection Script (PowerShell)

## Purpose
This script was created as a learning exercise to practice automation and evidence gathering using PowerShell. It scans a directory and its subdirectories, calculates file hashes, and identifies duplicate files.

## What it does
- Prompts the user for a directory path.
- Validates that the path exists.
- Recursively scans all files in the directory.
- Uses file hashes to detect duplicates.
- Outputs either:
  - "No duplicate files found."
  - Or a list of duplicate file paths.

## Relevance
Duplicate files can waste storage and create compliance risks if outdated or redundant versions remain in systems. Automating this check demonstrates:
- **Automation**: Reduces manual effort by scripting repetitive tasks.
- **System awareness**: Shows how to interact with file systems programmatically.
- **Evidence gathering**: Produces clear output that can be used in audits or control testing.

## Tools Used
- PowerShell (Windows scripting language)
- Built-in cmdlets: `Get-ChildItem`, `Get-FileHash`, `Group-Object`, `Where-Object`

## Notes
This is a simple automation script designed for learning. In practice, similar scripts can be extended to:
- Generate reports for compliance teams.
- Integrate with monitoring tools.
- Support IT control functions by validating file integrity and storage usage.
