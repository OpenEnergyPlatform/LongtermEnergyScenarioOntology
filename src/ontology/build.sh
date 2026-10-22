#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
output_dir="${1:-$repo_dir/build}"
robot_jar="${ROBOT_JAR:?Set ROBOT_JAR to the downloaded ROBOT jar path}"
mkdir -p "$output_dir"
cd "$repo_dir"

catalog=src/ontology/catalog-v001.xml
source=src/ontology/leso-edit.omn
sources=("$source" src/ontology/modules/leso-industry.omn src/ontology/modules/leso-transport.omn)

duplicate_ids="$(grep -hE '^(Class|Individual|AnnotationProperty|ObjectProperty|DataProperty): leso:LESO_[0-9]+' "${sources[@]}" | sed -E 's/^[^:]+: leso:(LESO_[0-9]+).*/\1/' | sort | uniq -d)"
if [[ -n "$duplicate_ids" ]]; then
  printf 'Duplicate LESO identifiers:\n%s\n' "$duplicate_ids" >&2
  exit 1
fi

java -jar "$robot_jar" --catalog "$catalog" convert \
  --input "$source" --output "$output_dir/leso-edit.owl"
java -jar "$robot_jar" --catalog "$catalog" convert \
  --input src/ontology/modules/leso-industry.omn \
  --output "$output_dir/leso-industry.owl"
java -jar "$robot_jar" --catalog "$catalog" convert \
  --input src/ontology/modules/leso-transport.omn \
  --output "$output_dir/leso-transport.owl"
java -jar "$robot_jar" --catalog "$catalog" merge \
  --input "$source" --output "$output_dir/leso-full.owl"
java -jar "$robot_jar" --catalog "$catalog" report \
  --input "$source" \
  --output "$output_dir/robot-report-core.tsv" --fail-on ERROR
java -jar "$robot_jar" --catalog "$catalog" report \
  --input src/ontology/modules/leso-industry.omn \
  --output "$output_dir/robot-report-industry.tsv" --fail-on ERROR
java -jar "$robot_jar" --catalog "$catalog" report \
  --input src/ontology/modules/leso-transport.omn \
  --output "$output_dir/robot-report-transport.tsv" --fail-on ERROR
java -jar "$robot_jar" reason \
  --input "$output_dir/leso-full.owl" --reasoner ELK \
  --output "$output_dir/leso-reasoned.owl"

for file in leso-edit.owl leso-industry.owl leso-transport.owl leso-full.owl; do
  test -s "$output_dir/$file"
done
