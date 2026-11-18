# LESO ontology workspace

This folder contains the editable source files for the Long-term Energy Scenario Ontology (LESO) together with the local OEO import used for offline work.

## Source structure

- `leso-edit.omn` is the primary editable LESO ontology source.
- `modules/leso-industry.omn` and `modules/leso-transport.omn` contain the editable sector modules.
- `imports/oeo_import.owl` is the local full OEO release used by LESO.
- `imports/oeo_terms.txt` inventories OEO seed terms and external ontology terms; the local OWL file is the full OEO release.
- `catalog-v001.xml` resolves ontology imports to the local files.
- `build.sh` converts the OMN sources, merges the import closure, runs ROBOT reports, and checks consistency with ELK.

This mirrors the OEO repository style more closely: editable ontology source is tracked as OMN, while merged or converted OWL files are treated as generated artifacts rather than primary source files.

The local full OEO release is pinned to OEO 2.14.0. Its 248 OEO seed terms and 11 external ontology terms are listed in `imports/oeo_terms.txt`. All OEO terms directly referenced by LESO are present and non-deprecated in OEO 2.14.0. OEO_00010248 is now labeled “heat gain process” (formerly “heat generation process”); the IRI remains unchanged. The LESO source defines 111 classes, 16 individuals, and one annotation property.

## Opening in Protege

Open `leso-edit.omn` from this directory. Protege should use `catalog-v001.xml` to resolve the OEO import from `imports/oeo_import.owl`.

## Generated artifacts

Run `ROBOT_JAR=/path/to/robot.jar bash src/ontology/build.sh` from the repository root. The script requires Java 11 or newer and writes `build/leso-full.owl`, a core OWL file, two sector OWL files, and validation reports. The full file includes the local OEO import and is the standalone download. The modular files retain imports and should be opened with the XML catalog from the source archive.

Generated OWL files are not tracked in Git. A tagged release attaches the four OWL files to GitHub Releases and publishes them on GitHub Pages. Pull requests and pushes to `production` run the same build and validation.
