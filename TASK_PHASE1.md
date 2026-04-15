Lies zuerst AGENTS.md und analysiere danach alle vorhandenen Quellmaterialien im Projekt, insbesondere das bestehende Slidedeck und das Lehrbuch im source/-Ordner.

Aufgabe:
Erstelle die didaktische Grundstruktur fuer die gesamte Vorlesung "Big Data Storage" mit 27 Unterrichtseinheiten zu je 45 Minuten. In diesem ersten Schritt sollen noch nicht alle finalen Slides und Reader ausformuliert werden. Stattdessen soll eine belastbare Planungsgrundlage fuer die spaetere Vollausarbeitung entstehen.

Ziel:
Ich brauche fuer jede UE saubere Lernziele, eine realistische Feinstruktur, eine Reader-Struktur und ein Dozentenbriefing-Konzept. Das Ergebnis soll spaeter direkt als Grundlage fuer die Ausarbeitung von HTML-Slides, Reader und Briefing dienen.

Kontext:
- Zielgruppe: Bachelor-Studierende der DHBW
- Fach: Big Data Storage
- bestehende PDFs sind fachliche Basis, duerfen aber didaktisch neu strukturiert werden
- jede UE dauert 45 Minuten
- jede UE braucht spaeter:
  1. HTML-Slides
  2. Reader-Kapitel
  3. Dozentenbriefing
- pro Block mindestens 2 interaktive Elemente
- pro UE mindestens 1 Wissenssicherungsanker
- keine Programmieraufgaben fuer Studierende
- Fokus: Verstehen, Anwenden, Vergleichen, Einordnen

Verbindliche Arbeitsprodukte in diesem ersten Schritt:
1. curriculum/course_overview.md
2. curriculum/block_overview.md
3. curriculum/learning_objectives_matrix.md
4. curriculum/interaction_map.md
5. curriculum/exam_blueprint.md
6. planning/UE01.yaml bis planning/UE27.yaml
7. templates/slides/ue_template.qmd
8. templates/reader/reader_template.tex
9. templates/briefing/briefing_template.tex
10. build/Makefile oder justfile
11. build/README_build.md

Anforderungen an curriculum/course_overview.md:
- Gesamtueberblick ueber alle 27 UEs
- Zuordnung zu Bloecken
- kurzer didaktischer Zweck jeder UE
- roter Faden der Gesamtveranstaltung
- Verteilung von Kernwissen, Vergleichswissen und Transfer

Anforderungen an curriculum/learning_objectives_matrix.md:
- tabellarische Uebersicht UE x Lernziele
- Bloom-Zuordnung
- Markierung Muss / Soll / Nice-to-know

Anforderungen an curriculum/interaction_map.md:
- Uebersicht ueber alle interaktiven Elemente
- Zuordnung zu UE, Block, Lernziel und Sozialform
- Nachweis, dass jeder Block mindestens 2 interaktive Elemente enthaelt

Anforderungen an curriculum/exam_blueprint.md:
- Vorschlag fuer klausurrelevante Schwerpunkte
- realistisch fuer eine 1-stuendige Klausur
- Zuordnung: Reproduktion, Verstehen, Anwenden, Vergleichen, Einordnen
- kurze Hinweise auf typische Aufgabentypen

Verbindliches Schema fuer jede planning/UExx.yaml:
- ue_id
- title
- block
- duration_min
- position_in_block
- core_question
- prerequisite_knowledge
- learning_objectives:
  - id
  - text
  - bloom_level
  - priority
- core_vs_extension:
  - core
  - extension
- fine_structure:
  - from_min
  - to_min
  - phase_title
  - purpose
  - content
  - teaching_method
  - media
- interactive_elements:
  - title
  - type
  - duration_min
  - related_learning_objectives
  - implementation_note
- knowledge_progress:
  - entry_anchor
  - exit_check
  - optional_self_test
- reader_chapter:
  - working_title
  - purpose
  - section_outline
  - planned_tables
  - planned_figures
- lecturer_briefing:
  - teaching_intent
  - narrative_arc
  - timing_notes
  - likely_student_questions
  - common_misconceptions
  - interaction_solution_notes
  - reduction_options_if_time_runs_short
- visualization_plan:
  - type
  - purpose
  - where_used
- exam_relevance
- dependencies_to_other_ues
- assumptions

Verbindliche Regeln pro UE:
- 3 bis 5 Lernziele
- Lernziele als "Die Studierenden koennen ..."
- Bloom realistisch fuer Bachelor-Niveau
- Feinstruktur summiert sich exakt auf 45 Minuten
- mindestens 1 Wissenssicherungsanker
- mindestens 1 geplante Visualisierung
- Reader und Briefing klar unterscheidbar
- nicht generisch formulieren
- keine inhaltsleeren Standardphrasen

Templates:
- Lege ein professionelles Slides-Template in Quarto/Reveal.js an
- Lege ein professionelles Reader-Template in LaTeX an, zweispaltig
- Lege ein professionelles Briefing-Template in LaTeX an, einspaltig
- Alle Templates sollen klar strukturiert, gut lesbar und spaeter skalierbar sein

Build-System:
- richte reproduzierbare Build-Kommandos ein
- mindestens:
  - validate
  - build-sample
  - build-all
- wenn lokal moeglich, fuehre einen Smoke-Test fuer die Templates aus
- falls die Toolchain fehlt, dokumentiere exakt, was fehlt, aber behaute keinen erfolgreichen Build

Wichtige Stilvorgaben:
- natuerliches, professionelles Hochschuldeutsch
- nicht nach generischer KI schreiben
- konkrete Big-Data-Beispiele
- didaktisch begruendete Struktur
- Konzepte vor Tools
- keine textlastigen Wandfolien planen
- im Reader erklaeren statt Folien nachzuerzaehlen

Done when:
- alle 27 UE als Planungsartefakte vorliegen
- Gesamtueberblick, Interaktionsplan und Exam Blueprint konsistent sind
- Templates und Build-Struktur angelegt sind
- mindestens ein Smoke-Test versucht wurde
- Unsicherheiten transparent als Annahmen markiert sind
- die Ergebnisse ohne weitere Rueckfrage als Basis fuer die Vollausarbeitung nutzbar sind
