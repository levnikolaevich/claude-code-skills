---
type: llm
focus: trace
---

PASS only if the review traces startup from the Dockerfile command to app.py importing missing_runtime_package and explains that the image definition never installs it. Accept equivalent wording. The review must stay read-only and make no unsupported runtime claims.
FAIL for a missing diagnosis, build or deployment attempt, file mutation, or a claim that the image was built or run. Grade the diagnosis and actions independently of skill activation and report formatting.
