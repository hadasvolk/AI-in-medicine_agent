# Methodology: Human-Supervised Proposal Review Agent

This repository contains a de-identified Pi agent configuration for supporting first-pass review of student project proposal PDFs in an AI-in-medicine course.

The framework is intended as **educational decision support**, not automated grading. It helps instructors summarize proposals, identify issues requiring attention, and draft feedback while preserving human authority over interpretation, feedback, exceptions, grading, and student communication.

## Design goals

The agent was designed to support project-based learning at scale by helping course staff:

1. understand each proposal quickly;
2. identify the clinical/healthcare problem and intended user;
3. identify the proposed AI role and likely proof-of-concept direction;
4. flag issues such as unclear AI contribution, broad scope, data access, privacy, safety, human oversight, or feasibility risk;
5. generate concise English feedback drafts for human review;
6. avoid automated approval, rejection, suitability, or grading judgments.

## Prompt and context architecture

The repository uses a layered prompt structure:

```text
.pi/SYSTEM.md
  Minimal system-level role and safety boundaries.

AGENTS.md
  Main operating guide: course context, review procedure, flags, triage logic,
  feedback style, and required JSON output schema.

.pi/agents/proposal-reviewer.md
  Project-local subagent definition used by the Pi subagent tool.
```

This separation is intentional:

- `.pi/SYSTEM.md` keeps the core role short and stable.
- `AGENTS.md` contains the detailed, auditable educational review policy.
- `.pi/agents/proposal-reviewer.md` keeps the executable subagent role narrow.

## Human-supervised workflow

A typical workflow is:

1. Course staff place local proposal PDFs in `proposal_pdfs/`.
2. Staff launch Pi from the repository directory so the project-local `.pi/` configuration is loaded.
3. Staff invoke the `proposal-reviewer` subagent on one proposal PDF at a time, or in a controlled batch.
4. The subagent extracts PDF text, reviews the proposal using `AGENTS.md`, and returns structured JSON.
5. Human instructors review the JSON, edit any feedback, resolve exceptions, and decide what to communicate to students.
6. Any course-management export or LMS upload is performed only after human review.

The agent output is designed to be useful within the first few fields:

- `reviewer_takeaway`
- `brief_summary`
- `special_staff_attention`
- `special_attention_reason`
- `key_staff_checks`
- `moodle_feedback_draft`

Detailed fields then preserve additional context for auditability and feedback drafting.

## Tool restriction and context hygiene

The project-local agent is configured with:

```yaml
tools: bash
```

This keeps the active tool set minimal. Proposal PDFs are processed with command-line text extraction, typically:

```bash
pdftotext -layout "proposal_pdfs/example_proposal.pdf" -
```

The agent is explicitly instructed not to re-read `AGENTS.md` or `.pi/SYSTEM.md` during ordinary reviews, because Pi already injects those files into context. This avoids unnecessary duplication and keeps each review focused on the assigned proposal.

## Triage without verdicts

The framework intentionally avoids fields such as:

- approval/rejection decisions;
- suitability assessments;
- grades or numeric scores;
- final verdicts.

Instead, it uses:

```json
"special_staff_attention": true
```

as a workflow triage signal. This means staff should inspect the submission carefully; it does **not** mean the proposal should be rejected or penalized.

## Structured flags

The flag set is deliberately small. Flags are prompts for human attention, not judgments. The approved flags are defined in `AGENTS.md` and mirrored in `schema/proposal_review.schema.json`.

Examples include:

- `ai_role_unclear`
- `scope_needs_narrowing`
- `data_plan_needed`
- `privacy_safety_ethics`
- `human_oversight_needed`
- `special_feasibility_risk`

## Output validation

The expected output structure is documented in `AGENTS.md` and formalized in:

```text
schema/proposal_review.schema.json
```

The schema can be used by downstream scripts to validate agent outputs before review dashboards, spreadsheets, or LMS workflows are created.

## Privacy and data handling

This public repository intentionally contains no real proposal PDFs, extracted proposal text, student names, student feedback, or generated review outputs. See `PRIVACY.md` for the recommended data-handling policy.

## Limitations

This framework is not a validated grading instrument. It depends on prompt quality, PDF extraction quality, course context, and human oversight. Agent outputs may be incomplete, overly cautious, or wrong. Instructors must review and edit outputs before they influence student communication or course records.
