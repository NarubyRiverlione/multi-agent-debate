# PRINCE2 Pipeline Ideas

> Status: idea / not yet built
> Last updated: 2026-04-06

---

## The Full Workflow

```
Brainstorm
    ↓  /debat + /debat-tech
Validated idea (debate results)
    ↓  /prince2   [to build]
PRINCE2 artifacts for stakeholder presentation
    ↓  /to-spec   [to build]
Spec-driven development
```

---

## The PRINCE2 Stage: "Starting Up a Project"

The target is the PRINCE2 **Starting Up a Project** stage — the artifacts needed before a full commitment is made. Four documents, presented to stakeholders for go/no-go.

| Artifact | What it is | Source in the pipeline |
|---|---|---|
| **Project Brief** | One-pager: what, why, who, rough scope | Brainstorm file + moderator recommendation |
| **Business Case** | Value vs cost vs risk justification | Business debate result (`-result.md`) |
| **Risk Register** | Named risks, likelihood, mitigation | Risk Analyst persona output |
| **Project Product Description** | What "done" looks like | Tech debate recommendation (`-tech-result.md`) |

---

## Skills to Build

### `/prince2`

- **Input**: a business debate result (`-result.md`) + a tech debate result (`-tech-result.md`)
- **Output**: the four PRINCE2 artifacts above, in a single markdown file (`-prince2.md`)
- **How**: reads both result files, maps persona outputs to artifact sections, fills PRINCE2 templates

### `/to-spec`

- **Input**: the `-prince2.md` file
- **Output**: OpenSpec-ready input — work packages, user stories, acceptance criteria
- **How**: translates the Project Product Description and approved scope into spec format

---

## Persona → PRINCE2 Mapping

The debate personas already produce PRINCE2-compatible content. The skill mostly reshapes it:

| Persona | Maps to |
|---|---|
| Change Advocate | Business Case — value / opportunity |
| Risk Analyst | Risk Register — risks, likelihood, mitigation |
| Pragmatist | Business Case — realistic cost and constraints |
| Status Quo Guardian | Business Case — cost of change, reasons to pause |
| User Voice | Project Product Description — user-facing definition of done |
| Tech Enthusiast | Project Product Description — technical capability unlocked |
| Conservative Engineer | Risk Register — technical risks and hidden costs |
| Pragmatic Engineer | Project Brief — realistic scope and delivery threshold |
| Moderator recommendation | Project Brief — approved direction and rationale |

---

## Open Questions

- Which PRINCE2 artifacts does the actual workplace require at stakeholder gate?
- Full PRINCE2 compliance vs lightweight templates — iterate based on real feedback
- Does `/to-spec` target OpenSpec specifically, or a generic spec format?
