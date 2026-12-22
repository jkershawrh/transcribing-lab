# CPU audio pipeline — OpenShift pilot, 2026-12-22

- Lab source: `2ae8d48c39b86ccdb4e83dda7d2d1e5fb59de394`.
- `helm lint pilot/chart` passed. A direct Helm install brought up all three
  component deployments. Antora 3.2.0 built the overview and learner guide.
- Each quickstart passed `make test-all` and `helm lint chart`.
- The operator sent a synthetic WAV to the running transcription service and
  forwarded its response to the running classification and extraction services.
  The transcription service called a live CPU Whisper model. Each service
  returned HTTP 200.

| Quickstart | Source revision | Running image digest |
|---|---|---|
| CPU transcription | `6f60477c305a06897dee2b55ab845884c46ee1d0` | `sha256:f77e1fdf9ffe58cef526aece92337cb17f77ccc3be081fa85642cad7623b9e5e` |
| Intent classification | `efbcaa4161aa3065f13d9fa94435c88cc416b0f9` | `sha256:3263a01618497f375d8590c0c207225463bd8471a1eace5bec8d8dfbb06add50` |
| Structured extraction | `b074e1ee8e99e7f87b60de3c5ee8b6e3a4eb03d1` | `sha256:94fd0b14ba45b23cd34383d7678280971a4a33d5ead2a37b81836ebd06bceb82` |

```json
{
  "transcript": {
    "text": "The blue package arrived on Tuesday.  Please update the delivery address."
  },
  "classification": {
    "candidates": ["delivery_address"],
    "label": "delivery_address"
  },
  "extraction": {
    "fields": {
      "arrival_day": "Tuesday",
      "package_color": "blue"
    }
  }
}
```

Scope: this was a direct OpenShift pilot run using operator access. It was
not provisioned by Launchpad and does not certify a seat, a benchmark, or
learner access.
