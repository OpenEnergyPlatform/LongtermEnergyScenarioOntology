# LESO ontology workspace

This folder contains the editable source files for the Long-term Energy Scenario Ontology (LESO) together with the local OEO import used for offline work.

## Source structure

- `leso-edit.omn` is the primary editable LESO ontology source.
- `modules/leso-transport.omn` contains the editable transport submodule.
- `imports/oeo_import.owl` is the local imported OEO module used by LESO.
- `imports/oeo_terms.txt` is the seed list for the local OEO import.
- `catalog-v001.xml` resolves ontology imports to the local files.

This mirrors the OEO repository style more closely: editable ontology source is tracked as OMN, while merged or converted OWL files are treated as generated artifacts rather than primary source files.

## Opening in Protege

Open `leso-edit.omn` from this directory. Protege should use `catalog-v001.xml` to resolve the OEO import from `imports/oeo_import.owl`.

## Generated artifacts

If needed, generated files such as `leso-edit.owl`, `leso-full.owl`, `leso-protege-view.owl`, and `modules/leso-transport.owl` can be recreated locally from the OMN sources, but they are not part of the primary tracked source layout.
