# AI-in-Medicine Proposal Review Agent

A de-identified Pi agent configuration for human-supervised review support of student project proposal PDFs in an AI-in-medicine course.

The framework is designed to help course staff review project proposals at scale while preserving human judgment. It summarizes proposals, extracts review-relevant details, flags issues for staff attention, and drafts concise English feedback. It does **not** make approval/rejection decisions, assign grades, or replace instructors.

## Repository contents

```text
AI-in-medicine_agent/
├── .pi/
│   ├── SYSTEM.md                         # Minimal system prompt replacing Pi's default coding prompt
│   └── agents/
│       └── proposal-reviewer.md          # Project-local subagent definition
├── AGENTS.md                             # Main operating guide and output schema
├── METHODS.md                            # Methodological description of the framework
├── PRIVACY.md                            # Student-data and human-oversight policy
├── schema/
│   └── proposal_review.schema.json       # JSON Schema for agent outputs
├── examples/
│   ├── synthetic_proposal.md             # Fully synthetic example proposal
│   └── synthetic_review_output.json      # Fully synthetic example output
├── proposal_pdfs/                        # Place local proposal PDFs here; ignored by git
├── proposal_texts/                       # Optional local text extracts; ignored by git
├── review_tasks.template.csv             # Public manifest template
├── outputs/                              # Local review outputs; ignored by git
└── scripts/
    └── check_public_clean.sh             # Basic pre-publication safety check
```

No real student proposal files, extracted proposal text, prompt dumps, or generated review outputs should be committed to git.

## Requirements

- [Pi coding agent](https://github.com/earendil-works/pi) or a compatible Pi installation with the `subagent` tool available.
- `pdftotext` for PDF text extraction.

Install `pdftotext` through Poppler:

```bash
# Debian/Ubuntu
sudo apt-get install poppler-utils

# macOS
brew install poppler
```

The project-local `proposal-reviewer` agent is configured with only:

```yaml
tools: bash
```

This is intentional. The reviewer only needs PDF text extraction, and avoiding the `read` tool keeps Pi from injecting the global skills catalogue into the child model context.

## Preparing local input files

For local use, copy proposal PDFs into:

```text
proposal_pdfs/
```

Then create a local task manifest if desired:

```text
review_tasks.local.csv
```

Use the same columns as `review_tasks.template.csv`:

```csv
group_id,pdf_file
G0001,proposal_pdfs/example_proposal.pdf
```

`review_tasks.csv`, `review_tasks.local.csv`, `proposal_pdfs/*`, `proposal_texts/*`, and `outputs/*` are ignored by git because they may contain student information or local paths.

## Important launch rule

Start Pi **from this directory** when using the project-local proposal reviewer:

```bash
cd AI-in-medicine_agent
pi
```

Project-local subagent discovery depends on the parent Pi session's current working directory. If Pi is launched elsewhere, the `proposal-reviewer` agent in `.pi/agents/` may not be discovered.

## Example subagent call

From a Pi session launched inside this directory:

```json
{
  "agent": "proposal-reviewer",
  "agentScope": "project",
  "cwd": ".",
  "task": "Review proposal_pdfs/example_proposal.pdf. Extract text from the PDF if needed. Return valid JSON only."
}
```

For multiple proposals, pass several tasks to the `subagent` tool, each pointing to a specific local `proposal_pdfs/*.pdf` file.

## Review behavior

The review assistant should:

- act as a helper for human course staff, not final authority;
- start with scan-friendly fields such as `reviewer_takeaway`, `brief_summary`, `special_staff_attention`, `special_attention_reason`, and `key_staff_checks`;
- use `special_staff_attention` only as a workflow triage signal, not as a verdict;
- extract the problem, intended user, AI role, and likely proof-of-concept direction;
- apply only the trimmed flags from `AGENTS.md` when useful;
- draft concise English-only feedback for staff review;
- avoid course-fit labels, verdicts, decisions, grades, and numeric scores;
- return valid JSON only for proposal-review tasks.

Faculty/course staff remain responsible for final decisions, feedback, exceptions, grading, and communication with students.

## Output schema

The expected JSON output is documented in `AGENTS.md` and formalized in:

```text
schema/proposal_review.schema.json
```

A fully synthetic example is available at:

```text
examples/synthetic_review_output.json
```

## Privacy and public-release check

Before publishing or updating the repository, run:

```bash
./scripts/check_public_clean.sh
```

The script checks for common accidental inclusions such as local paths, email addresses, proposal files, extracted text, and generated outputs. Passing the script does not replace human review.

See `PRIVACY.md` for the recommended student-data and human-oversight policy.

## Citation

A generic `CITATION.cff` file is included. Before publication, update it with final authorship, repository URL, release tag, and DOI if available.

## License

This repository is released under the MIT License. See `LICENSE`.
