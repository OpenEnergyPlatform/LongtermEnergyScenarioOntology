<!-- SPDX-License-Identifier: MIT -->

# Contributing to LESO

Use an issue or pull request in the [LESO repository](https://github.com/OpenEnergyPlatform/LongtermEnergyScenarioOntology) to propose a term, definition, mapping, or correction. For a new term, explain the scenario data it describes, why an existing OEO term is insufficient, and cite a source for the definition where possible.

Create a branch from `production` and edit the Manchester syntax sources in `src/ontology/`: `leso-edit.omn` for cross-sector terms, `modules/leso-industry.omn` for industry, or `modules/leso-transport.omn` for transport. Add new direct OEO seed IRIs to `imports/oeo_terms.txt` only when needed, and regenerate the local OEO import as part of a separately reviewed dependency update. Record each new LESO term and direct OEO seed import in `CHANGELOG.md`.

Before opening a pull request, run `ROBOT_JAR=/path/to/robot.jar bash src/ontology/build.sh` with Java 11 or newer and ROBOT 1.9.10. The GitHub **Ontology validation** workflow runs the same checks on pull requests. Include the reason for the change, affected identifiers, and any known ROBOT warnings in the pull request.

The source of record is OMN. Generated OWL files in `build/` are release artifacts and should not be committed. Releases follow [RELEASE_PROCEDURE.md](RELEASE_PROCEDURE.md). All participants follow the [Code of Conduct](CODE_OF_CONDUCT.md).
