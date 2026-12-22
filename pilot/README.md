# Run the CPU audio processing pilot

The pilot deploys three independently maintained quickstarts: CPU transcription,
intent classification, and structured extraction. See [pinned sources](quickstarts.yaml)
and the [learner steps](../content/modules/ROOT/pages/run.adoc).

## Deployment

Supply a values file with the three published image repositories and tags and
the complete CPU model transcription URL. Keep machine-specific values outside
this repository.

```sh
helm lint pilot/chart
helm upgrade --install cpu-audio-pilot pilot/chart -f /path/to/site-values.yaml --wait
```

The vendored charts were packaged from the revisions listed in
`quickstarts.yaml`. The classifier and extractor receive separate values; both
consume the transcript from the first service.

## Evidence

[The OpenShift pilot run](evidence/2026-12-22-openshift-pilot.md) verified the
WAV-to-JSON workload. The [validation matrix](validation_matrix.yaml) also
records the separate one-seat Launchpad order, Showroom access, and learner
terminal workload checks.
