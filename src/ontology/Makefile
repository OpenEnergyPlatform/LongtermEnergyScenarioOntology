JAVA ?= $(USERPROFILE)\Downloads\Protege-5.6.4-win\Protege-5.6.4\jre\bin\java.exe
ROBOT_JAR ?= $(USERPROFILE)\tools\robot\robot.jar
ROBOT ?= "$(JAVA)" -jar "$(ROBOT_JAR)"
CATALOG = catalog-v001.xml
OEO_SOURCE = mirror/oeo-full.owl
OEO_TERMS = imports/oeo_terms.txt
OEO_IMPORT = imports/oeo_import.owl
EDIT = leso-edit.omn
EDIT_OWL = leso-edit.owl
FULL = leso-full.owl

.PHONY: import convert merge report clean

import:
	$(ROBOT) extract --method STAR --input $(OEO_SOURCE) --term-file $(OEO_TERMS) --copy-ontology-annotations true --annotate-with-source true --output $(OEO_IMPORT)

convert:
	$(ROBOT) --catalog $(CATALOG) convert --input $(EDIT) --output $(EDIT_OWL)

merge:
	$(ROBOT) --catalog $(CATALOG) merge --input $(EDIT) --output $(FULL)

report:
	$(ROBOT) --catalog $(CATALOG) report --input $(EDIT) --output reports/leso-report.tsv

clean:
	if exist "$(EDIT_OWL)" del "$(EDIT_OWL)"
	if exist "$(FULL)" del "$(FULL)"
	if exist "reports\leso-report.tsv" del "reports\leso-report.tsv"
