# LESO ontology workspace

This folder contains the editable LESO ontology and the local OEO import setup.

## Files

- `leso-edit.omn` is the editable Manchester/OMN source ontology.
- `leso-edit.owl` is an OWL/XML version of the same ontology for direct Protege opening.
- `leso-protege-view.owl` is a merged inspection file with a distinct ontology IRI so Protege cannot confuse it with an already opened `leso-edit.owl` session.
- `catalog-v001.xml` tells Protege and ROBOT to resolve the OEO import to the local file.
- `imports/oeo_import.owl` is currently a local full OEO 2.8.0 copy so the ontology opens offline.
- `imports/oeo_terms_from_user.txt` is the normalized version of `../../import LESO from OEO 162 terms.txt`.
- `imports/oeo_terms.txt` is the combined seed list for generating the extracted OEO import module. It includes the normalized user terms plus OEO/OBO support terms referenced directly by LESO axioms.
- `mirror/oeo-full.owl` is the pinned OEO 2.8.0 source used for ROBOT extraction.
- `run-robot.ps1` contains Windows-friendly ROBOT commands for extraction, conversion, merging, reporting, and reasoning.
- `Makefile` contains the same ROBOT command ideas for environments where `make` works reliably.

## Opening in Protege

Open `leso-edit.owl` from this directory. Protege should find `catalog-v001.xml` automatically and load OEO from `imports/oeo_import.owl` instead of downloading it.

If you prefer editing in Manchester syntax, open `leso-edit.omn` instead.

For checking whether all imported OEO terms are present, open `leso-protege-view.owl` in a fresh Protege window. It contains no imports and should show the merged LESO plus OEO module directly.

If Protege asks about import resolution, choose the local file:

`src/ontology/imports/oeo_import.owl`

## Generating a smaller OEO import

Install ROBOT and run this from `src/ontology`:

```powershell
powershell -ExecutionPolicy Bypass -File .\run-robot.ps1 import
```

This replaces `imports/oeo_import.owl` with an extracted module based on `imports/oeo_terms.txt`.

On this machine, `run-robot.ps1` calls `C:\Users\kande\tools\robot\robot.jar` with the Java 11 runtime bundled with Protege. This avoids the system Java 8 runtime that is still first on the global PATH.

## Creating OWL/RDFXML release files

Once ROBOT is installed:

```powershell
powershell -ExecutionPolicy Bypass -File .\run-robot.ps1 convert
powershell -ExecutionPolicy Bypass -File .\run-robot.ps1 merge
powershell -ExecutionPolicy Bypass -File .\run-robot.ps1 view
powershell -ExecutionPolicy Bypass -File .\run-robot.ps1 report
powershell -ExecutionPolicy Bypass -File .\run-robot.ps1 reason
```

`convert` rewrites `leso-edit.owl` from `leso-edit.omn`. `merge` writes `leso-full.owl`, which includes the imported terms in one merged file. `view` writes `leso-protege-view.owl` with a distinct ontology IRI for inspection in Protege. `report` writes `reports/leso-report.tsv`. `reason` writes `reports/leso-reasoned.owl`.
