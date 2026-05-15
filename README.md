# Kapro Example: Argo CD Pattern

This repository explains how Argo CD fits the Kapro model.

The current built-in Kapro backend is Flux. Treat this repository as an
integration pattern for an Argo actuator/plugin, not as a claim that Argo is a
default built-in backend.

```mermaid
flowchart LR
  Kapro[Kapro release decision] --> Plugin[Argo actuator plugin]
  Plugin --> AppSet[Argo CD ApplicationSet]
  AppSet --> Apps[Generated Applications]
  Apps --> Clusters[Target clusters]
  Apps --> Status[Health and sync status]
  Status --> Kapro
```

## What This Shows

- Kapro still owns waves, approvals, and release status.
- Argo CD still owns sync, drift correction, and health.
- The actuator translates a Kapro version decision into an Argo Application or
  ApplicationSet revision.

## Directories

```text
argocd/     Example Argo CD Application and ApplicationSet
plugins/    Example Kapro PluginRegistration objects
pipelines/  Kapro Pipeline that would drive the integration
releases/   Release intent
```

