Lies zuerst AGENTS.md vollständig und halte dich strikt daran.

Neue verbindliche Entscheidung:
- Slides werden ab jetzt mit LaTeX Beamer erstellt.
- Der bisherige HTML/Quarto/Reveal.js-Pfad wird nicht weiterverfolgt.
- Reader bleiben grundsätzlich erhalten, sollen aber Umlaute korrekt darstellen.
- Briefings bleiben grundsätzlich erhalten, sollen leicht erweitert werden.

Aufgabe:
1. Stelle die Slide-Produktion vollständig auf LaTeX Beamer um.
2. Erstelle ein professionelles Beamer-Template für die Vorlesung.
3. Überarbeite UE01 und UE02 als Pilot:
   - UE01: Reader mit korrekten Umlauten
   - UE02: Briefing leicht erweitern
   - UE02: vollständiges LaTeX-Beamer-Slidedeck auf Produktionsniveau
4. Richte den Build sauber getrennt ein:
   - build-slides
   - build-reader
   - build-briefing
   - build-sample
   - clean

Qualitätsanforderungen für die Slides:
- 45 Minuten tragfähig
- ca. 18–24 inhaltliche Folien
- professionelles visuelles Erscheinungsbild
- keine Textwüsten
- mindestens 2 Visualisierungen
- mindestens 1 Interaktionsfolie
- mindestens 1 Transferfolie
- mindestens 1 Wissenssicherungsfolie
- Diagramme, Vergleichsstrukturen und Architektur-Skizzen bevorzugen
- nicht generisch schreiben

Build:
- versuche zu bauen
- behebe Fehler, wenn möglich
- wenn Toolchain fehlt, dokumentiere präzise, was fehlt
- behaupte keinen erfolgreichen Build, wenn er nicht lief

Output:
- LaTeX-Beamer-Template
- überarbeiteter Reader UE01
- leicht erweitertes Briefing UE02
- neues Slidedeck UE02 in LaTeX
- aktualisierte Build-Struktur
- kurze Notiz in build/notes_phase2.md
