# Live labs (GitHub Codespaces + Floci)

Hands-on labs that run in the **student's own GitHub Codespace** (their free
120 core-hours/month), with [Floci](https://github.com/floci-io/floci) emulating
AWS locally. No cloud account is involved and the labs cost us nothing.

| Lab | Folder |
|---|---|
| Serverless order pipeline: S3 → SQS → Lambda → DynamoDB, then Terraform | `serverless-pipeline/` |

Student-facing text is Hebrew only. Maintainer docs (this file) are English.

## How a lab works

- `.devcontainer/` boots Python 3.12 + Docker-in-Docker + AWS CLI v2 + Terraform,
  then `post-start.sh` runs Floci (pinned image, persistent volume `floci-data`)
  and pre-pulls the Lambda Python runtime.
- `.lab/bin/lab` is the student CLI (`status`, `show`, `hint`, `check`,
  `doctor`, `reset-cloud`). Checks read Floci state with boto3; challenges 3
  and 5 also run real end-to-end probes under `lab-check/` and clean up.
- Progress is local (`.lab-state/progress.json`). Reporting it to the site
  API is a separate, later step.
- VS Code's terminal has no bidi support, so the CLI prints Hebrew in visual
  order with `python-bidi`. Set `LAB_BIDI=0` in a bidi-capable terminal.
  Avoid parentheses and arrows in Hebrew CLI strings: python-bidi doesn't
  mirror them.

## Publishing a lab

Codespaces bills the student only when the lab is in its own **public** repo:

```sh
git subtree split --prefix labs/serverless-pipeline -b lab-serverless-pipeline
git push git@github.com:<org>/lab-serverless-pipeline.git lab-serverless-pipeline:main
```

The "Open lab" link is
`https://codespaces.new/<org>/lab-serverless-pipeline?quickstart=1`.

## Testing

`tools/e2e-serverless-pipeline.sh` wipes Floci, then for challenges 1–5 asserts
that `lab check N` fails, applies the reference solution, and asserts that it
passes. Run it inside a lab Codespace (or anywhere with Docker, AWS CLI v2 and
`pip install boto3 python-bidi`) when you bump the Floci image.
