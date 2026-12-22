# Architecture — Trusted Agency Lab

Model serving is via Red Hat OpenShift AI 2.22+ LLMInferenceService (KServe) on Intel Xeon + Intel accelerator nodes. The chart does not embed raw vLLM/TGI — it consumes an OpenShift AI Route supplied via `inference_endpoint`.

```mermaid
flowchart LR
  Caller --> "agent-passport" --> "agent-authority" --> Backend["OpenShift AI LLMInferenceService<br/>KServe Route<br/>inference_endpoint"]
```

Re-export: npx @mermaid-js/mermaid-cli -i docs/ARCHITECTURE.md -o docs/images/architecture.svg

TrustyAI (when enabled via `trustyai.enabled`) observes inference traffic for bias/fairness metrics via the OpenShift AI TrustyAI operator.
