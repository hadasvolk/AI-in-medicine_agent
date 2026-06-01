# AI-in-Medicine Proposal Review Agent

A de-identified Pi agent configuration for human-supervised review support of student project proposal PDFs in an AI-in-medicine course.

The framework is designed to help course staff review project proposals at scale while preserving human judgment. It summarizes proposals, extracts review-relevant details, flags issues for staff attention, and drafts concise feedback.

## Repository contents

```text
AI-in-medicine_agent/
├── .pi/
│   ├── SYSTEM.md                         # Minimal system prompt replacing Pi's default coding prompt
│   └── agents/
│       └── proposal-reviewer.md          # Project-local subagent definition
├── AGENTS.md                             # Main operating guide and output schema
├── schema/
│   └── proposal_review.schema.json       # JSON Schema for agent outputs
├── examples/
│   ├── synthetic_proposal.md             # Fully synthetic example proposal
│   └── synthetic_review_output.json      # Fully synthetic example output
├── proposal_pdfs/                        # Place local proposal PDFs here; ignored by git
├── proposal_texts/                       # Optional local text extracts; ignored by git
├── review_tasks.template.csv             # Public manifest template
├── outputs/                              # Local review outputs; ignored by git
```

## Requirements

- [Pi coding agent](https://github.com/earendil-works/pi) or a compatible Pi installation with the `subagent` tool available.
- `pdftotext` for PDF text extraction.


## Important launch rule

Start Pi **from this directory** when using the project-local proposal reviewer:

```bash
cd AI-in-medicine_agent
pi
```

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


## Output schema

The expected JSON output is documented in `AGENTS.md` and formalized in:

```text
schema/proposal_review.schema.json
```

A fully synthetic example is available at:

```text
examples/synthetic_review_output.json
```
