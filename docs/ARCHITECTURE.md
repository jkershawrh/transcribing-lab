# Architecture — Transcribing Lab

```mermaid
flowchart LR
  Caller --> "transcribing-customer-service" --> "drift-canary" --> Backend
```

Re-export: npx @mermaid-js/mermaid-cli -i docs/ARCHITECTURE.md -o docs/images/architecture.svg
