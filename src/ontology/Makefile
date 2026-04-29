JAVA ?= $(USERPROFILE)\Downloads\Protege-5.6.4-win\Protege-5.6.4\jre\bin\java.exe
ROBOT_JAR ?= $(USERPROFILE)\tools\robot\robot.jar
ROBOT ?= "$(JAVA)" -jar "$(ROBOT_JAR)"
CATALOG = catalog-v001.xml
EDIT = leso-edit.omn
EDIT_OWL = leso-edit.owl
FULL = leso-full.owl
TRANSPORT = modules/leso-transport.omn
TRANSPORT_OWL = modules/leso-transport.owl

.PHONY: convert merge clean

convert:
	$(ROBOT) --catalog $(CATALOG) convert --input $(TRANSPORT) --output $(TRANSPORT_OWL)
	$(ROBOT) --catalog $(CATALOG) convert --input $(EDIT) --output $(EDIT_OWL)

merge:
	$(ROBOT) --catalog $(CATALOG) merge --input $(EDIT) --output $(FULL)

clean:
	if exist "$(EDIT_OWL)" del "$(EDIT_OWL)"
	if exist "$(FULL)" del "$(FULL)"
	if exist "$(TRANSPORT_OWL)" del "$(TRANSPORT_OWL)"
