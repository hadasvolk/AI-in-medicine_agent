# Project Proposal: WardRound Compass

**Team:** Alex Example, Jordan Sample, Casey Demo  
**Course:** AI in Medicine Project Course

## Problem

During inpatient rotations, medical students often struggle to prepare efficiently for morning rounds. Relevant information is distributed across admission notes, progress notes, medication lists, laboratory trends, imaging reports, and nursing updates. This can make it difficult for learners to identify the most important overnight changes and prepare focused questions for the clinical team.

## Proposed solution

We propose a teaching-focused AI assistant that helps medical students practice pre-round preparation using synthetic patient charts. The assistant would summarize key overnight events, highlight abnormal laboratory trends, list active medications, and generate a short checklist of issues the student should consider before rounds.

## Intended users

The primary users are medical students during internal medicine teaching exercises. Faculty tutors could also use the tool to create structured simulation cases.

## AI role

The system would use a large language model to extract and summarize information from synthetic chart excerpts. It would not provide diagnosis or treatment recommendations. Instead, it would organize information and ask reflective questions such as, "What additional information would you want before presenting this patient?"

## Proof-of-concept plan

For the course demo, we would create three synthetic inpatient cases. The prototype would accept a mock chart packet, produce a pre-round summary, and generate a checklist for discussion. We would compare the AI-generated checklist with a faculty-created checklist to identify missing or misleading points.

## Data and privacy

Only synthetic patient data would be used. No real patient records, hospital identifiers, or student clinical notes would be uploaded.

## Human oversight and limitations

The tool is intended for education only. Faculty would review generated outputs before using them in teaching. The system may omit important details or overemphasize irrelevant findings, so students would be taught to verify the output against the source material.
