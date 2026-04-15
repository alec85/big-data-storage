#!/usr/bin/env bash
set -euo pipefail

missing=0

required_keys=(
  "ue_id:" "title:" "block:" "duration_min:" "position_in_block:"
  "core_question:" "prerequisite_knowledge:" "learning_objectives:"
  "core_vs_extension:" "fine_structure:" "interactive_elements:"
  "knowledge_progress:" "reader_chapter:" "lecturer_briefing:"
  "visualization_plan:" "exam_relevance:" "dependencies_to_other_ues:" "assumptions:"
)

for f in planning/UE*.yaml; do
  for key in "${required_keys[@]}"; do
    if ! grep -q "$key" "$f"; then
      echo "Missing key $key in $f" >&2
      missing=1
    fi
  done
  if ! grep -q "duration_min: 45" "$f"; then
    echo "duration_min not 45 in $f" >&2
    missing=1
  fi
  if ! grep -q "learning_objectives:" "$f"; then
    echo "learning_objectives missing in $f" >&2
    missing=1
  fi
  if ! grep -q "fine_structure:" "$f"; then
    echo "fine_structure missing in $f" >&2
    missing=1
  fi
  if ! grep -q "interactive_elements:" "$f"; then
    echo "interactive_elements missing in $f" >&2
    missing=1
  fi
  if ! grep -q "knowledge_progress:" "$f"; then
    echo "knowledge_progress missing in $f" >&2
    missing=1
  fi
  if ! grep -q "reader_chapter:" "$f"; then
    echo "reader_chapter missing in $f" >&2
    missing=1
  fi
  if ! grep -q "lecturer_briefing:" "$f"; then
    echo "lecturer_briefing missing in $f" >&2
    missing=1
  fi
  if ! grep -q "visualization_plan:" "$f"; then
    echo "visualization_plan missing in $f" >&2
    missing=1
  fi
  if ! grep -q "exam_relevance:" "$f"; then
    echo "exam_relevance missing in $f" >&2
    missing=1
  fi
  if ! grep -q "dependencies_to_other_ues:" "$f"; then
    echo "dependencies_to_other_ues missing in $f" >&2
    missing=1
  fi
  if ! grep -q "assumptions:" "$f"; then
    echo "assumptions missing in $f" >&2
    missing=1
  fi
  # simple check for from/to minutes summing is not possible without parser
  if ! grep -q "from_min: 0" "$f"; then
    echo "from_min 0 missing in $f" >&2
    missing=1
  fi
  if ! grep -q "to_min: 45" "$f"; then
    echo "to_min 45 missing in $f" >&2
    missing=1
  fi
done

if [ "$missing" -ne 0 ]; then
  echo "Validation failed" >&2
  exit 1
fi

echo "Validation passed"
