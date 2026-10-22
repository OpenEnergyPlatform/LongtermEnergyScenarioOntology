---
name: Release issue
about: Track a LESO ontology release
title: "Release v0.1.0"
labels: []
assignees: ""
---

## Scope

Version and planned date:

Changes included:

Changes deferred:

## Checklist

- [ ] Confirm `VERSION`, `CITATION.cff`, OMN version IRIs, and `CHANGELOG.md` agree.
- [ ] Confirm direct OEO seed imports and LESO terms are recorded in the changelog.
- [ ] Run `src/ontology/build.sh` and review the ROBOT reports.
- [ ] Merge a reviewed release pull request into `production`.
- [ ] Confirm GitHub Pages uses GitHub Actions as its source.
- [ ] Tag the merged `production` commit and confirm the release workflow passes.
- [ ] Check the four OWL assets in GitHub Releases and downloads on GitHub Pages.

See [RELEASE_PROCEDURE.md](https://github.com/OpenEnergyPlatform/LongtermEnergyScenarioOntology/blob/production/RELEASE_PROCEDURE.md).
