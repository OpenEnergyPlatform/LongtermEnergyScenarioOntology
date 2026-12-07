<!--
SPDX-FileCopyrightText: 2024 Ludwig Hülk <https://github.com/Ludee> © Reiner Lemoine Institut
SPDX-FileCopyrightText: Long-term Energy Scenario Ontology (LESO) <https://github.com/OpenEnergyPlatform/LongtermEnergyScenarioOntology/>
SPDX-License-Identifier: CC0-1.0
-->

# Changelog

All notable changes to this project will be documented in this file.  
For each version, important additions, changes and removals are listed here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

Maintenance rule:
Every new LESO term and every new direct OEO import should be recorded in this changelog before the next release is cut.

## [0.1.0] - pending first release

This release candidate contains 116 LESO classes, 29 LESO individuals, one LESO annotation property, and 258 OEO seed terms.
The local OEO import is pinned to version 2.14.0.

### Changed

- Defined the existing food and tobacco, pulp and paper, steel, engineering, and vehicle construction sectors by the WZ 2008 boundaries of AGEB lines 47, 48, 54, 57, and 58, respectively. Added their AGEB division links while retaining IDs, scenario aliases, existing relationships, and CRF mappings. Matching a scenario label does not establish matching sector coverage.
- Prefixed the English labels of 11 WZ 2008-annotated industry sectors with `AGEB`. This is a naming change only: IDs, alternative labels, definitions, mappings, and sector relationships are unchanged. The LESO residual sector remains unprefixed.
- Explicitly asserted `subsector of` the non-metallic minerals sector (`LESO_00000106`) on glass and building materials while retaining their links to energy-intensive industry.
- Explicitly asserted `subsector of` the energy-intensive industry sector (`LESO_00000118`) on its six existing members: chemicals, non-ferrous metals, pulp and paper, steel, glass, and building materials. The aggregate's membership and scope are unchanged.
- Added `has subsector` links from the non-metallic minerals sector (`LESO_00000106`) to AGEB lines 52 and 53 (`LESO_00000142` and `LESO_00000143`) and asserted the inverse `subsector of` links on both AGEB sectors. Together the two lines cover WZ 2008 C23. The existing glass and building materials links remain an alternative breakdown of C23.
- Expanded the chemicals sector (`LESO_00000104`) from WZ 2008 C20 to C20 and C21. Added `has subsector` links to AGEB lines 49 and 50 (`LESO_00000139` and `LESO_00000140`) and asserted the inverse `subsector of` links on both AGEB sectors. The energy-intensive industry aggregate now documents C21 through its existing chemicals component. IDs, labels, CRF mappings, and OEO imports are unchanged.
- Documented the AGEB balance line numbers and German row labels for the existing WZ-aligned industry individuals. Recorded split, partial, residual and aggregate correspondences without treating them as synonyms. Added `Metallerzeugung` as a German alternative label for the steel sector's C24.1 correspondence; no changes to sector facts or CRF mappings.
- Revised gross fossil CO2 emission value (`LESO_00000080`) to represent a fossil CO2 emission rate before subtracting separately accounted removals, following Ariadne v1.0. Fossil-source CCS treatment is documented separately. Moved the class under quantity value and added mass-per-time, reporting-period, and CO2-topic axioms. Kept the ID and labels; no new imports or descriptor classes.
- Documented WZ 2008 groups and classes C24.4, C24.53, and C24.54 for non-ferrous metals (`LESO_00000105`) and aligned the energy-intensive industry's aggregate code list (`LESO_00000118`) with its six LESO subsectors. Defined other industries (`LESO_00000102`) as the residual within the LESO industry division, keeping AG Energiebilanzen exclusions as reference only. Sector relationships and CRF mappings are unchanged.
- Renamed chlorine (`LESO_00000047`) to molecular chlorine to distinguish Cl2 from the chemical element. Retained `chlorine` and `Cl2` as alternative labels and kept its ID, parent, and normal-state axiom unchanged. Replaced the definition source with ChEBI's dichlorine entry.
- Distinguished traditional biomass (`LESO_00000020`) by its household cooking or heating use rather than fuel composition alone. Retained its biomass and solid-biofuel parents, linked it to the traditional bioenergy use role, and added definition sources from IEA and IPCC.
- Reclassified energy transition (`LESO_00000128`) directly under process (`BFO_0000015`), supplied through the existing OEO import, instead of transformative measure. Updated its definition and distinguished the system-level transformation from policies and measures that support it, while preserving its ID, labels, and guidance for model-specific investment categories. No new dependencies were added.
- Added `role of some building` to building energy efficiency role (`LESO_00000022`), inherited by its high/medium/low subclasses, and clarified its study-dependent classification meaning rather than physical energy efficiency itself. Replaced the generic `characteristic of` bearer restriction of Kyoto Protocol greenhouse gas role (`LESO_00000081`) with `role of some greenhouse gas`. Reused the existing OEO-supplied `RO_0000081` dependency; existing IDs, labels, building classifications, and vehicle roles are unchanged.
- Clarified heated building area quantity value (`LESO_00000084`) as a heated floor-area indicator, retained inherited area-unit and size axioms, and added temporal context. Documented that floor-area measurement bases are not interchangeable and that actual heating-process instances are not required for scenario projections or zero values.
- Defined carbon sequestration quantity value (`LESO_00000093`) as a reporting-period total or average rate on a CO2-mass basis, not a stored-stock value. Replaced the mass-only unit restriction with mass-or-mass/time alternatives, added a reporting interval, and retained the CO2-topic axiom. Added references to IPCC SR1.5 (2018), Annex I: Glossary, and IPCC AR6 WGIII (2022), Chapter 12, section 12.3; clarified biological/geological scope and the distinction between fossil CCS, atmospheric CO2 removal, and net negative emissions.
- Added reporting-interval and energy-or-average-rate unit axioms to energy demand value (`LESO_00000094`), retained its quantity value parent, and clarified required energy versus energy used, including observed and projected values, demand levels, and peak-versus-average power interpretation.
- Added reporting-interval and mass/volume/count total-or-rate unit axioms to material production quantity value (`LESO_00000090`); clarified that it measures produced physical output rather than material input, rated capacity, or stock.
- Added reference-time and count/mass/volume unit axioms to stock quantity value (`LESO_00000091`), and clarified its physical-stock scope and beginning-/end-period reference conventions, rather than per-time flows or monetary asset values.
- Added reporting-interval and count/mass/volume total-or-rate unit axioms to gross stock addition quantity value (`LESO_00000092`). Retained its labels while qualifying sales and registrations as stock additions only when they represent entries into the defined stock boundary, before subtracting removals. All three classes remain under quantity value without physical-object or process existence restrictions, preserving valid zero values.
- Linked annualized investment cost value (`LESO_00000088`) to OEO investment cost, a reporting period, and composite currency-per-time units. Clarified annualization as equivalent annual payments under stated economic-lifetime and annualization assumptions, rather than annual expenditure alone, and added a PyPSA definition source.
- Classified production-capacity-specific investment cost value (`LESO_00000089`) under relational quantity value, linked it to OEO investment cost, and added currency-per-capacity unit restrictions for power, storage energy, and material production capacity, including mass/volume/count throughput units. Clarified that the denominator must represent rated capacity rather than actual output, and that capacity normalization does not itself imply annualization. Added PyPSA sources for the power and storage capacity cases.
- Clarified nameplate capacity addition value (`LESO_00000082`) and energy storage capacity addition value (`LESO_00000083`) as gross additions before subtracting retirements or removals. Added links to the relevant objects and a reporting period, and unit restrictions allowing either period totals (power or energy) or average addition rates (power/time or energy/time), without reclassifying either value as a maximum value.
- Corrected the output restriction of pulp and paper production (`LESO_00000079`) to allow pulp or paper, including production of both, instead of requiring paper output in every case.
- Added electric arc furnace steel production (`LESO_00000009`) as an additional parent of DRI-EAF steel production (`LESO_00000010`) and scrap-EAF steel production (`LESO_00000011`), preserving their primary/secondary production classifications and existing input axioms.
- Updated the local full OEO import from 2.8.0 to 2.14.0. All previously listed 241 OEO seed terms remain present and non-deprecated; `OEO_00010248` changed its preferred label from “heat generation process” to “heat gain process” without changing its IRI.
- Replaced the newly deprecated `OEO_00010234` (“has energy input”) with `OEO_00020462` (“decreases energy”) in three industry process axioms.
- Corrected the OEO seed list with seven directly referenced terms: `OEO_00000020` (greenhouse gas), `OEO_00000350` (quantity value), `OEO_00010079` (emission value), `OEO_00020143` (area value), `OEO_00040010` (has unit), `OEO_00320000` (transport performance value), and `OEO_00020462` (decreases energy).

### Added

- `LESO_00000149` `coastal and inland navigation`: Transport activity for AGEB line 64. The reporting note distinguishes fishing vessel fuel and separately booked seagoing bunkers from the activity definition.
- `LESO_00000150` `AGEB transport sector`: Individual of OEO transport sector for the line 65 subtotal. Its `dct:subject` annotations reference the four activities for lines 61 to 64: rail, road, aviation, and coastal and inland navigation.
- `OEO_00010285` `watercraft`: Recorded as a direct seed for the navigation activity's vehicle participant; already available in the pinned OEO import.
- `LESO_00000137` `AGEB industry sector division`: Separate WZ 2008-based reporting division for the German energy balance, distinct from the LESO scenario and CRF divisions.
- `LESO_00000138` `AGEB other mining and quarrying sector`: Non-fuel mining and quarrying in WZ 2008 B08 (AGEB line 46).
- `LESO_00000139` `AGEB basic chemicals sector`: Basic chemical manufacturing in C20.1 (line 49).
- `LESO_00000140` `AGEB other chemical industry sector`: Remaining chemical manufacturing plus pharmaceuticals (line 50).
- `LESO_00000141` `AGEB rubber and plastics products sector`: C22 product manufacturing, separate from basic polymers and rubber in primary forms (line 51).
- `LESO_00000142` `AGEB glass and ceramics sector`: Glass and specified ceramics and refractories (line 52).
- `LESO_00000143` `AGEB stone and earth processing sector`: Remaining non-metallic mineral manufacture in C23, including cement and lime (line 53).
- `LESO_00000144` `AGEB non-ferrous metals and foundries sector`: Non-ferrous metal production and all C24.5 foundries, including iron and steel casting (line 55).
- `LESO_00000145` `AGEB metalworking sector`: Steel tubes, other first processing of iron and steel, and fabricated metal products (line 56).
- `LESO_00000146` `AGEB other economic branches sector`: Residual defined within the AGEB industrial balance and its WZ 2008 exclusions (line 59).
- `LESO_00000147` `AGEB mining, quarrying and manufacturing sector`: Industrial final energy reporting subtotal (AGEB line 60), with explicit `has subsector` and inverse `subsector of` assertions for all 14 constituent sectors (lines 46 to 59). No new OEO imports or equivalence axioms.
- `LESO_00000148` `AGEB households and GHD sector`: AGEB line 68, the combined scope of households and GHD (lines 66 and 67). Reuses OEO household and commercial sector classes in `has subsector some` restrictions, without creating duplicate row individuals.
- `OEO_00000128` `energy demand sector` and `OEO_00000214` `household sector`: Recorded as direct seeds for line 68; both are already available in the pinned OEO import.
- `LESO_00000135` `energy transformation input value` and `LESO_00000136` `energy transformation output value`: Energy values for amounts reported on the input and output sides of energy transformation. Both use `dct:subject` to reference the transformation type without requiring a process occurrence. Carriers and accounting conventions remain row-level annotations.
- `OEO_00050019` `energy value` and `OEO_00020003` `energy transformation`: Recorded as direct seed dependencies for the parent class and topic of the two transformation values. Both are already supplied by the pinned OEO import.
- `LESO_00000134` `traditional bioenergy use role`: Role borne by solid biofuel used or designated for household cooking or heating with an open fire or an inefficient stove. No new import dependencies.
- `BFO_0000008` `temporal region`: Recorded as a direct seed dependency through the existing OEO import for the reporting-time context of heated building area; no separate BFO import was added.
- `BFO_0000148` `zero-dimensional temporal region`: Recorded as a direct seed dependency through the existing OEO import for the reference time of stock quantity values; no separate BFO import was added.
- `OEO_00040004` `currency`: Recorded as a direct OEO seed dependency for the numerator of investment-cost rate and capacity-normalized units.
- `UO_0000002` `mass unit`, `UO_0000095` `volume unit`, and `UO_0000189` `count unit`: Recorded as direct seed dependencies supplied through the existing OEO import for material production-capacity denominators; no separate UO import was added.
- `OEO_00020056` `quantity value of`: Recorded as a direct OEO seed dependency for linking capacity-addition values to the artificial objects or storage objects they quantify.
- `OEO_00010473` `has linear unit numerator` and `OEO_00010477` `has linear unit denominator`: Recorded as direct OEO seed dependencies for composite capacity-addition rate units.
- `OEO_00370002` `refers to temporal region`: Recorded as a direct OEO seed dependency for the reporting period of capacity-addition values.
- `BFO_0000038` `one-dimensional temporal region`, `UO_0000003` `time unit`, `UO_0000111` `energy unit`, and `UO_0000113` `power unit`: Recorded as direct seed dependencies supplied through the existing OEO import; no separate BFO or UO imports were added.
- `LESO_00000133` `pulp`: Portion of matter composed of cellulose-rich fibres separated from virgin or recovered sources for industrial use, with Wikipedia's "Pulp (paper)" article as the definition source.
- `LESO_00000095` `air-source heat pump`: Heat pump that extracts thermal energy from air as its heat source.
- `LESO_00000096` `ground-source heat pump`: Heat pump that extracts thermal energy from the ground as its heat source.
- `LESO_00000097` `high-temperature heat pump`: Heat pump designed to supply thermal energy at a temperature classified as high for its application.
- `LESO_00000098` `low-temperature heat pump`: Heat pump designed to supply thermal energy at a temperature classified as low for its application.
- `LESO_00000099` `hybrid heat-pump system`: Heater with a combustion-based heater part and a heat-pump part, comprising a coordinating master control according to the European Commission definition.
- `OEO_00310014` `combustion-based heater`: Imported from OEO for defining the components of a hybrid heat-pump system.
- `OEO_00020494` `ethene`: Imported from OEO for annotating scenario variables concerning ethene or ethylene.
- `LESO_00000100` `engineering sector`: Scenario sector approximately aligned with AGEB mechanical engineering and mapped to the broader CRF manufacturing-industries-and-construction sector.
- `LESO_00000101` `food and tobacco sector`: Scenario sector approximately aligned with AGEB food and tobacco and mapped to the broader CRF manufacturing-industries-and-construction sector.
- `LESO_00000102` `other industries sector`: Residual scenario industry sector approximately aligned with AGEB other economic branches.
- `LESO_00000103` `vehicle construction sector`: Scenario sector approximately aligned with AGEB vehicle construction and CRF transport equipment.
- `LESO_00000104` `chemicals sector`: Scenario aggregation of basic and other chemical industries, with a close mapping to the CRF chemical industry.
- `LESO_00000105` `non-ferrous metals sector`: Scenario sector with narrower CRF mappings to aluminium, magnesium, lead, and zinc production.
- `LESO_00000106` `non-metallic minerals sector`: Scenario aggregation covering glass, ceramics, stone, earth, and related mineral industries.
- `LESO_00000107` `pulp and paper sector`: Scenario sector approximately aligned with the AGEB paper industry sector.
- `LESO_00000108` `steel sector`: Scenario sector aligned to WZ 2008 C24.1, the code referenced by AGEB line 54, and closely mapped to CRF iron and steel production.
- `LESO_00000109` `building retrofit`: Process in which an existing building is modified while retaining its identity, typically to improve its energy performance in long-term energy scenarios.
- `LESO_00000110` `reporting boundary specification`: Data descriptor for stating whether an entity or category is included in or excluded from the calculation boundary of a reported value.
- `LESO_00000111` `inclusion specification`: Reporting-boundary specification for categories included in a reported value.
- `LESO_00000112` `exclusion specification`: Reporting-boundary specification for categories excluded from a reported value.
- `LESO_00000113` `non-energy use inclusion specification`: Inclusion descriptor for reported values whose boundary includes non-energy use.
- `LESO_00000114` `non-energy use exclusion specification`: Exclusion descriptor for reported values whose boundary excludes non-energy use.
- `LESO_00000115` `international bunkers inclusion specification`: Inclusion descriptor for reported values whose boundary includes international aviation and maritime bunkers.
- `OEO_00000119` `data descriptor`: Added as a direct OEO seed import and used as the parent of reporting boundary specification.
- `OEO_00010041` `CRF sector (IPCC 2006): manufacturing industries and construction`: Added as a direct OEO seed import and used as the `skos:broadMatch` target for the four detailed scenario industry sectors.
- `OEO_00010164` `CRF sector (IPCC 2006): mineral industry`: Added as a direct OEO seed import for mapping the non-metallic minerals sector.
- `OEO_00010167` `CRF sector (IPCC 2006): metal industry`: Added as a direct OEO seed import for mapping the non-ferrous metals sector.
- `OEO_00010355` `CRF sector (IPCC 2006): aluminium production`: Added as a direct OEO seed import for a narrower non-ferrous-metals mapping.
- `OEO_00010356` `CRF sector (IPCC 2006): magnesium production`: Added as a direct OEO seed import for a narrower non-ferrous-metals mapping.
- `OEO_00010357` `CRF sector (IPCC 2006): lead production`: Added as a direct OEO seed import for a narrower non-ferrous-metals mapping.
- `OEO_00010358` `CRF sector (IPCC 2006): zinc production`: Added as a direct OEO seed import for a narrower non-ferrous-metals mapping.
- `OEO_00010359` `CRF sector (IPCC 2006): other metal industry`: Added as a direct OEO seed import for a narrower non-ferrous-metals mapping.
- `LESO_00000116` `WZ 2008 classification code`: Annotation property for recording the Wirtschaftszweige 2008 boundary associated with a LESO scenario sector.
- `LESO_00000117` `LESO scenario industry sector division`: Sector division that organises LESO industry-sector categories independently of the CRF reporting structure.
- `LESO_00000118` `energy-intensive industry sector`: Industry-sector aggregation comprising chemicals, steel, non-ferrous metals, pulp and paper, glass, and building materials.
- `LESO_00000119` `glass sector`: Scenario industry sector aligned with WZ 2008 group C23.1.
- `LESO_00000120` `building materials sector`: Scenario industry sector covering WZ 2008 division C23 except group C23.1.
- `OEO_00000368` `sector division`: Imported from OEO to type the LESO scenario industry sector division.
- `OEO_00000504` `is defined by`: Imported from OEO to connect scenario sectors to their sector division.
- `OEO_00010467` `has subsector`: Imported from OEO to represent sector aggregations and their constituent sectors.
- `OEO_00020463` `combined cycle gas power plant`: Added as a direct OEO seed import for annotating combined-cycle gas power plants.
- `OEO_00020464` `open cycle gas power plant`: Added as a direct OEO seed import for annotating open-cycle gas power plants.
- `OEO_00110019` `transmission grid`: Added as a direct OEO seed import for annotating electricity transmission grids.
- `OEO_00110020` `distribution grid`: Added as a direct OEO seed import for annotating electricity distribution grids.
- `OEO_00410056` `energy transmission function`: Added as a direct OEO seed import for representing the function realized by transmission grids.
- `LESO_00000121` `LESO scenario land sector division`: Sector division that organises LESO land-related scenario categories independently of the CRF and KSG reporting structures.
- `LESO_00000122` `land-use sector`: Scenario sector for emissions and removals associated with land remaining in the same land-use category.
- `LESO_00000123` `land-use-change sector`: Scenario sector for emissions and removals associated with conversion from one land-use category to another.
- `OEO_00010048` `CRF sector (IPCC 2006): land use, land-use change and forestry`: Added as a direct OEO seed import and used as a broader mapping for the LESO land sectors.
- `OEO_00010071` `KSG sector land use, land-use change and forestry`: Added as a direct OEO seed import and used as a broader mapping for the LESO land sectors.
- `LESO_00000124` `technology configuration specification`: Data descriptor for stating how a technology is configured with respect to a component, process, or technical feature.
- `LESO_00000125` `CCS technology configuration specification`: Technology-configuration descriptor for distinguishing whether carbon capture and storage is included.
- `LESO_00000126` `CCS-equipped technology specification`: Descriptor for technology configurations that include CCS, with `with CCS` and `w/ CCS` as alternative labels.
- `LESO_00000127` `non-CCS technology specification`: Descriptor for technology configurations that explicitly exclude CCS, with `without CCS` and `w/o CCS` as alternative labels.
- `LESO_00000128` `energy transition`: Transformative process in which the structure of an energy system changes substantially and persistently, with `Energiewende` as a German alternative label.
- `OEO_00140149` `transformative measure`: Added as a direct OEO seed import and used as the parent of energy transition.
- `LESO_00000129` `fugitive emission`: Emission involving intentional or unintentional releases from equipment or systems, potentially comprising multiple gases.
- `LESO_00000130` `non-heating energy-use specification`: Reporting-boundary descriptor for non-heating energy uses, including scenario-dependent categories such as appliances and lighting, cooling, ventilation, and auxiliary energy.

### Changed

- Added direct SKOS mappings between all nine LESO scenario industry sectors and the closest available OEO CRF sectors. Detailed CRF categories that are not yet represented in OEO are documented in comments.
- Added WZ 2008 classification annotations to all nine existing LESO scenario industry sectors and modelled glass and building materials as subsectors of non-metallic minerals.
- Modelled the energy-intensive industry sector as an aggregation of six non-overlapping LESO sectors while keeping CRF sectors as external SKOS mappings rather than hierarchical parents.
- Corrected the Manchester syntax of SKOS mapping values by representing their targets as explicit IRIs and removed an unrelated mapping from the chemicals sector to CRF CO2 emissions from biomass.
- Distinguished land use from land-use change as two LESO scenario sectors while keeping emission/removal quantity types and numerical sign conventions independent from the sector classification.
- Added explicit, disjoint CCS-equipped and non-CCS technology configuration descriptors without treating absent CCS information as logical evidence for a non-CCS configuration.
- Distinguished the general energy-transition process from model-specific investment aggregations labelled `Energiewende`.
- Added fugitive emission as a process-level emission category without introducing a separate fugitive-emission quantity value.

### Removed

- None.

### Initial ontology content prepared 2026-05-05

#### Added

- Initial LESO ontology content with a main editable ontology file, transport and industry modules, a local OEO import, and catalog-based Protégé import resolution.
- 92 LESO classes added across the core ontology, the transport module, and the industry module.
- 219 direct OEO seed imports added for reuse and alignment with OEO terminology.
- Direct OEO cost imports expanded to include the variable cost branch: `variable cost`, `variable production cost`, `fuel cost`, and `electricity cost`.

##### LESO Core Terms

- `LESO_00000020` `traditional biomass`: Biomass aggregate of wood fuels, agricultural by-products, and dung used for heating and cooking.
- `LESO_00000021` `building`: Broad building class for scenario variables where OEO currently lacks a general building class.
- `LESO_00000022` `building energy efficiency role`: Role for classifying buildings by scenario-specific energy efficiency.
- `LESO_00000023` `high building energy efficiency role`: Role for buildings classified as high-efficiency in a study.
- `LESO_00000024` `medium building energy efficiency role`: Role for buildings classified as medium-efficiency in a study.
- `LESO_00000025` `low building energy efficiency role`: Role for buildings classified as low-efficiency in a study.
- `LESO_00000026` `high-efficiency building`: Building that bears a high building energy efficiency role.
- `LESO_00000027` `medium-efficiency building`: Building that bears a medium building energy efficiency role.
- `LESO_00000028` `low-efficiency building`: Building that bears a low building energy efficiency role.
- `LESO_00000034` `plastic waste`: Portion of matter consisting of discarded plastic material after primary use.
- `LESO_00000035` `plastic waste recycling`: Recycling process with plastic waste as physical input.
- `LESO_00000036` `chemical recycling of plastic waste`: Plastic waste recycling based on chemical conversion into substances or feedstocks.
- `LESO_00000037` `mechanical recycling of plastic waste`: Plastic waste recycling based on mechanical treatment without intended polymer-structure change.
- `LESO_00000040` `space heating`: Heat transfer process for maintaining or raising indoor temperature.
- `LESO_00000080` `gross fossil CO2 emission value`: Emission value for fossil-origin carbon dioxide before subtraction of captured or stored carbon dioxide.
- `LESO_00000081` `Kyoto Protocol greenhouse gas role`: Reporting role for greenhouse gases included in the Kyoto Protocol basket.
- `LESO_00000082` `nameplate capacity addition value`: Quantity value for increases in nameplate capacity over a reporting period.
- `LESO_00000083` `energy storage capacity addition value`: Quantity value for increases in energy storage capacity over a reporting period.
- `LESO_00000084` `heated building area quantity value`: Area value for the heated area of buildings.
- `LESO_00000088` `annualized investment cost value`: Quantity value for annualized investment cost values, added because energy system scenario investment cost values are usually reported in annualized form.
- `LESO_00000089` `production-capacity-specific investment cost value`: Quantity value for investment cost normalized by production capacity, intended for cross-sector units such as EUR/kW, EUR/kWh, or per-unit material production capacity.
- `LESO_00000090` `material production quantity value`: Quantity value for annual material output values, intended for units such as kt/yr or barrel/yr and broad enough to cover both mass-based and volume-based production reporting.
- `LESO_00000091` `stock quantity value`: Quantity value for stock variables such as the stock of vehicles, heat pumps, or similar entities.
- `LESO_00000092` `gross stock addition quantity value`: Quantity value for gross additions to stock, intended for variables such as sales, new additions, or new vehicle registrations.
- `LESO_00000093` `carbon sequestration quantity value`: Quantity value for sequestered carbon dioxide, intended for variables such as geological storage quantities reported in mass units.
- `LESO_00000094` `energy demand value`: Quantity value for required or projected energy, distinguished from realized energy consumption and usable with energy forms such as steam as contextual annotations.

##### LESO Transport Module Terms

- `LESO_00000049` `vehicle category role`: Role used to classify vehicles in harmonised scenario reporting categories.
- `LESO_00000050` `passenger car segment role`: Vehicle category role for passenger car size segments.
- `LESO_00000051` `compact car segment role`: Passenger car segment role for compact cars.
- `LESO_00000052` `midsize car segment role`: Passenger car segment role for midsize cars.
- `LESO_00000053` `large car and SUV segment role`: Passenger car segment role for aggregated large-car and SUV categories.
- `LESO_00000054` `commercial vehicle category role`: Vehicle category role for commercial vehicles.
- `LESO_00000055` `light commercial vehicle role`: Commercial vehicle role for vehicles up to 3.5 t gross vehicle weight.
- `LESO_00000056` `heavy commercial vehicle role`: Commercial vehicle role for vehicles above 3.5 t gross vehicle weight.
- `LESO_00000057` `truck 12 t gross vehicle weight role`: Heavy commercial vehicle role for 12 t truck categories.
- `LESO_00000058` `truck above 12 t gross vehicle weight role`: Heavy commercial vehicle role for truck categories above 12 t.
- `LESO_00000059` `domestic transport`: Transport that starts and ends within the same country.
- `LESO_00000060` `aviation transport`: Transport process in which an aircraft participates as the vehicle.
- `LESO_00000061` `rail transport`: Transport process in which a train participates as the vehicle.
- `LESO_00000062` `road transport`: Transport process in which a road vehicle participates as the vehicle.
- `LESO_00000063` `domestic aviation transport`: Domestic transport by aircraft.
- `LESO_00000064` `international aviation transport`: Cross-border aviation transport.
- `LESO_00000065` `domestic aviation passenger transport`: Domestic aviation transport of people.
- `LESO_00000066` `domestic aviation freight transport`: Domestic aviation transport of goods.
- `LESO_00000067` `international aviation freight transport`: International aviation transport of goods.
- `LESO_00000068` `rail passenger transport`: Rail transport of people.
- `LESO_00000069` `rail freight transport`: Rail transport of goods.
- `LESO_00000070` `road freight transport`: Road transport of goods.
- `LESO_00000071` `non-motorised transport`: Transport by walking, bicycle, or similar non-motorised means.
- `LESO_00000072` `motorised individual transport`: Private transport in which people use a car for movement.
- `LESO_00000073` `public road transport`: Public transport on roads.
- `LESO_00000074` `ride-sharing and pooling`: Passenger transport in which multiple passengers share a road vehicle.
- `LESO_00000085` `passenger transport performance value`: Transport performance value for accumulated passenger transport distance.
- `LESO_00000086` `freight transport performance value`: Transport performance value for accumulated freight transport distance.
- `LESO_00000087` `vehicle distance value`: Transport performance value for accumulated vehicle travel distance.

##### LESO Industry Module Terms

- `LESO_00000001` `metal production`: Production process with a metal as physical output.
- `LESO_00000004` `steel production`: Metal production with steel as physical output.
- `LESO_00000005` `primary steel production`: Steel production based predominantly on virgin iron-bearing raw materials or intermediates.
- `LESO_00000006` `secondary steel production`: Steel production based predominantly on recycled steel feedstocks.
- `LESO_00000007` `blast furnace-basic oxygen furnace steel production`: Primary steel production via a blast furnace and basic oxygen furnace route.
- `LESO_00000008` `direct reduction iron production`: Metal production in which iron ore is reduced to direct reduced iron.
- `LESO_00000009` `electric arc furnace steel production`: Steel production using an electric arc furnace.
- `LESO_00000010` `direct reduced iron-electric arc furnace steel production`: Primary steel production using direct reduced iron in electric arc furnace steelmaking.
- `LESO_00000011` `scrap-electric arc furnace steel production`: Secondary steel production using steel scrap in electric arc furnace steelmaking.
- `LESO_00000012` `aluminium production`: Metal production with aluminium as physical output.
- `LESO_00000013` `primary aluminium production`: Aluminium production based predominantly on virgin aluminium-bearing raw materials.
- `LESO_00000014` `secondary aluminium production`: Aluminium production based predominantly on recycled aluminium feedstocks.
- `LESO_00000015` `iron ore`: Iron-bearing mineral feedstock for iron and steel production.
- `LESO_00000016` `metallurgical coke`: Solid carbon-rich material produced from coal and used as fuel and reducing agent in metallurgy.
- `LESO_00000017` `direct reduced iron`: Solid metal portion of matter produced by reducing iron ore without melting it.
- `LESO_00000018` `scrap`: Recovered or discarded material used as feedstock for recycling or secondary production.
- `LESO_00000019` `steel scrap`: Scrap consisting predominantly of steel.
- `LESO_00000029` `energy carrier switch`: Process in which one energy carrier is replaced by another for an energy service or production activity.
- `LESO_00000030` `olefins`: Chemical substances that contain at least one carbon-carbon double bond.
- `LESO_00000031` `aromatics`: Chemical substances containing aromatic ring structures.
- `LESO_00000032` `methanol-to-olefins production`: Production process using methanol as input to produce olefins.
- `LESO_00000033` `methanol-to-aromatics production`: Production process using methanol as input to produce aromatics.
- `LESO_00000038` `steam generation and distribution`: Process covering the generation and distribution of steam for industrial or energy-related use.
- `LESO_00000039` `industrial furnace`: Heater or heat-generating unit used in industry to provide high-temperature heat.
- `LESO_00000041` `cement clinker`: Intermediate non-metallic mineral material produced in cement manufacture.
- `LESO_00000042` `hydraulic binder`: Non-metallic mineral that reacts with water and hardens by hydration.
- `LESO_00000043` `glass`: Amorphous inorganic non-metallic mineral material produced by melting and cooling silica-based raw materials.
- `LESO_00000044` `calcium oxide`: Non-metallic mineral consisting of CaO.
- `LESO_00000045` `petroleum naphtha`: Refinery-derived intermediate hydrocarbon liquid stream.
- `LESO_00000046` `steam cracking`: Thermal cracking reaction, typically of hydrocarbons such as petroleum naphtha, to produce lighter hydrocarbons.
- `LESO_00000047` `chlorine`: Portion of matter with chemical formula Cl2 and gaseous normal state.
- `LESO_00000048` `aluminium`: Solid metal portion of matter consisting predominantly of aluminium.
- `LESO_00000075` `non-metallic mineral production`: Production process with a non-metallic mineral as physical output.
- `LESO_00000076` `cement production`: Non-metallic mineral production with cement as physical output.
- `LESO_00000077` `glass production`: Non-metallic mineral production with glass as physical output.
- `LESO_00000078` `calcium oxide production`: Non-metallic mineral production with calcium oxide as physical output.
- `LESO_00000079` `pulp and paper production`: Aggregated production process for pulp, paper, or both in scenario reporting.

##### Direct OEO Seed Imports

The following direct OEO seed terms are imported and tracked in `src/ontology/imports/oeo_terms.txt`.  
Supporting dependency terms from BFO, RO, and IAO are resolved separately and are not repeated here.

```text
OEO_00010035
OEO_00010000
OEO_00000068
OEO_00010024
OEO_00000074
OEO_00000073
OEO_00010223
OEO_00140003
OEO_00140004
OEO_00140006
OEO_00140007
OEO_00010214
OEO_00010277
OEO_00010276
OEO_00010138
OEO_00010141
OEO_00000006
OEO_00140083
OEO_00010140
OEO_00240029
OEO_00000084
OEO_00240027
OEO_00010269
OEO_00000088
OEO_00000093
OEO_00000094
OEO_00240010
OEO_00000405
OEO_00140039
OEO_00040009
OEO_00010175
OEO_00010165
OEO_00010166
OEO_00010052
OEO_00010059
OEO_00010062
OEO_00010342
OEO_00010201
OEO_00010200
OEO_00010168
OEO_00010202
OEO_00010050
OEO_00010053
OEO_00010049
OEO_00020107
OEO_00140040
OEO_00320043
OEO_00010246
OEO_00010139
OEO_00000132
OEO_00140050
OEO_00000009
OEO_00000139
OEO_00020204
OEO_00310015
OEO_00320002
OEO_00320003
OEO_00320061
OEO_00320062
OEO_00320064
OEO_00020208
OEO_00020206
OEO_00020207
OEO_00020205
OEO_00020256
OEO_00000147
OEO_00020117
OEO_00020127
OEO_00140146
OEO_00240024
OEO_00000159
OEO_00010210
OEO_00010131
OEO_00010135
OEO_00020114
OEO_00000165
OEO_00140080
OEO_00050016
OEO_00020168
OEO_00140116
OEO_00000013
OEO_00030002
OEO_00000131
OEO_00020149
OEO_00010224
OEO_00140005
OEO_00010025
OEO_00140144
OEO_00000184
OEO_00010146
OEO_00010148
OEO_00010155
OEO_00000183
OEO_00010245
OEO_00310018
OEO_00140013
OEO_00050017
OEO_00000204
OEO_00000205
OEO_00000211
OEO_00000212
OEO_00000218
OEO_00010086
OEO_00140159
OEO_00000219
OEO_00000220
OEO_00320059
OEO_00000227
OEO_00000240
OEO_00020167
OEO_00020145
OEO_00020146
OEO_00010069
OEO_00010067
OEO_00010065
OEO_00010066
OEO_00010068
OEO_00000251
OEO_00000252
OEO_00000258
OEO_00010145
OEO_00010156
OEO_00000025
OEO_00010484
OEO_00010317
OEO_00010316
OEO_00010318
OEO_00020427
OEO_00230003
OEO_00000292
OEO_00000027
OEO_00010211
OEO_00240035
OEO_00240031
OEO_00010417
OEO_00000303
OEO_00000308
OEO_00000311
OEO_00240028
OEO_00010282
OEO_00010263
OEO_00000322
OEO_00000323
OEO_00240038
OEO_00000324
OEO_00010030
OEO_00230013
OEO_00350000
OEO_00330007
OEO_00330002
OEO_00010216
OEO_00330008
OEO_00140078
OEO_00050018
OEO_00240003
OEO_00010019
OEO_00010089
OEO_00020115
OEO_00020116
OEO_00340062
OEO_00320018
OEO_00320025
OEO_00310005
OEO_00020423
OEO_00030004
OEO_00010380
OEO_00020085
OEO_00010094
OEO_00320022
OEO_00000361
OEO_00000387
OEO_00020307
OEO_00000389
OEO_00110001
OEO_00240034
OEO_00010017
OEO_00000207
OEO_00010082
OEO_00010280
OEO_00000422
OEO_00010278
OEO_00010023
OEO_00010275
OEO_00010274
OEO_00010292
OEO_00320040
OEO_00000439
OEO_00010219
OEO_00000447
OEO_00000001
OEO_00000042
OEO_00000061
OEO_00000097
OEO_00000182
OEO_00000210
OEO_00000256
OEO_00000331
OEO_00000332
OEO_00000390
OEO_00000529
OEO_00000530
OEO_00000532
OEO_00000533
OEO_00010218
OEO_00010248
OEO_00010315
OEO_00020039
OEO_00020074
OEO_00140033
OEO_00140076
OEO_00140101
OEO_00160005
OEO_00240025
OEO_00240030
OEO_00240032
OEO_00310008
OEO_00360001
OEO_00010489
OEO_00010490
```

#### Changed

- Established changelog maintenance rules for ontology development: every new LESO term and every new direct OEO import should be recorded here before release.

#### Removed

- None.

## [0.0.0] Repository creation - 2025-10-10

### Added

- GitHub repository.
- `.gitignore`.
- LICENSES (`CC0-1.0` OR `MIT`).
