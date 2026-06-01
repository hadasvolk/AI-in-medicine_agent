# Privacy, Student Data, and Human Oversight

This repository is designed to be public and de-identified. It should contain only agent configuration, documentation, generic templates, schemas, and synthetic examples.

## Do not commit student data

Do **not** commit:

- real proposal PDFs;
- extracted proposal text;
- LMS or gradebook exports;
- student names, email addresses, IDs, or comments;
- generated review outputs from real proposals;
- prompt dumps or provider payloads from real runs;
- local absolute paths that reveal private directory structure or institutional data locations.

The repository `.gitignore` is configured to ignore common local data locations:

- `proposal_pdfs/*.pdf`
- `proposal_texts/*`
- `outputs/*`
- `review_tasks.csv`
- `review_tasks.local.csv`

Use `review_tasks.template.csv` as the public template and keep populated manifests local.

## Human oversight policy

The proposal-review assistant is a staff-support tool. It must not be used as an autonomous grader or decision maker.

Human instructors/course staff must retain responsibility for:

- interpreting proposal content;
- deciding what feedback to send;
- resolving missing or ambiguous submissions;
- handling exceptions and accommodations;
- assigning grades or administrative status;
- communicating with students.

The agent output is intended to help staff review faster and more consistently, not to replace judgment.

## Medical and educational boundaries

The assistant reviews student proposals as educational artifacts. It must not provide patient-specific advice, diagnosis, treatment, triage, prescribing, or clinical recommendations.

Flags such as `privacy_safety_ethics` or `human_oversight_needed` are prompts for instructor attention. They are not clinical determinations and are not student penalties.

## Public examples

Public examples in this repository must be fully synthetic. Do not lightly edit or paraphrase real student submissions for public release.

## Pre-release check

Before publishing or updating the repository, run:

```bash
./scripts/check_public_clean.sh
```

This script performs basic checks for proposal files, generated outputs, local paths, emails, and non-English/Hebrew text that may indicate accidental inclusion of private data. Passing the script does not replace human review.
