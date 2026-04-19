# AGENTS.md

## Projektkontext

Du arbeitest an der vollständigen didaktischen Neuaufbereitung der Bachelor-Vorlesung
"Big Data Storage" an der DHBW.

Die Vorlesung umfasst 27 Unterrichtseinheiten (UE) mit jeweils 45 Minuten.
Es existieren bereits ein bestehendes Slidedeck und ein Lehrbuch als Quellenbasis.
Diese Materialien duerfen explizit verwendet, neu strukturiert, didaktisch verdichtet
und verbessert werden.

Ziel ist eine professionell wirkende, konsistente und didaktisch saubere Lehrumgebung,
bestehend aus:
- HTML-basierten Slides fuer die Lehre am Bildschirm
- einem Reader-Kapitel pro UE
- einem Dozentenbriefing pro UE
- klaren Lernzielen und einer belastbaren Feinstruktur pro UE

## Zielgruppe und didaktischer Anspruch

Zielgruppe:
- Bachelor-Studierende der DHBW
- kein Master-Niveau
- begrenzte Zeit
- praxisnah, aber ohne Tool-Overkill

Didaktische Leitlinien:
- Konzepte vor Implementierungsdetails
- Verstehen, Anwenden, Vergleichen vor Detailwissen
- reale Big-Data-Architekturen als Beispiele
- klare Trennung zwischen:
  - Muss-Wissen
  - Soll-Einordnung
  - Nice-to-know
- explizite Lernzieltransparenz
- klausurorientierte Verdichtung ohne Bulimie-Lernen
- keine aktiven Programmieraufgaben fuer Studierende
- interaktive Elemente dienen Verstaendnis, Transfer und Reflexion

## Verbindliche technische Produktionsentscheidung

Verwende diesen Stack:

1. Slides:
    - LaTeX Beamer
    - professionelles, modernes Erscheinungsbild
    - geeignet für 45 Minuten Vorlesung
    - ca. 18–24 Folien pro UE
    - visuell stark (Diagramme, Vergleichsstrukturen, Architektur-Skizzen)
    - keine textlastigen Folien
    - Der HTML/Quarto/Reveal.js-Ansatz wird nicht weiterverfolgt.

2. Reader:
   - LaTeX
   - professionelles zweispaltiges Layout
   - fuer Nachbereitung und Klausurvorbereitung geeignet
   - erklaerend, nicht redundant zu den Slides

3. Dozentenbriefing:
   - LaTeX
   - professionelles einspaltiges Layout
   - nur fuer den Dozenten
   - dient der Lehrvorbereitung, nicht den Studierenden

4. Planungsartefakte:
   - HTML-basiert
   - bevorzugt Quarto + Reveal.js
   - professionelles, modernes Erscheinungsbild
   - gute Typografie, klares Layout, saubere visuelle Hierarchie
   - visuell ansprechend, aber nicht verspielt   - YAML oder Markdown
   - pro UE ein strukturiertes Planungsdokument
   - diese Datei ist die fachlich-didaktische Single Source of Truth

## Makrostruktur der Veranstaltung

Wenn keine abweichende, bessere Struktur aus den Quellmaterialien zwingend folgt,
verwende diese 6 Bloecke als Standardgeruest:

Block A (UE 1-4): Orientierung und Fundament
- Big Data aus Storage-Sicht
- Daten, Workloads, Zugriffsmuster
- Partitionierung, Replikation, Konsistenz
- CAP und Trade-offs

Block B (UE 5-7): Storage-Paradigmen im Ueberblick
- Klassifikation von Storage-Systemen
- Datenmodelle und Zugriffsformen
- Vergleich und Einordnung

Block C (UE 8-13): NoSQL im Detail
- Motivation NoSQL
- Key-Value
- Document Stores
- Wide Column Stores
- Konsistenzmodelle
- Vergleich und Use Cases

Block D (UE 14-18): Distributed File Systems und Object Stores
- Motivation
- HDFS Architektur
- HDFS Eigenschaften
- Object Stores
- Vergleich und moderne Architekturen

Block E (UE 19-23): Processing-nahe Speicher und Oekosystem
- Hadoop-Oekosystem
- HBase
- MapReduce
- Spark
- Lambda/Kappa und Architekturmuster

Block F (UE 24-27): Einordnung, Praxis und Pruefung
- Architekturbeispiele
- Entscheidungslogiken
- Wiederholung und Vergleich
- Klausurvorbereitung

## Verbindliche Anforderungen pro UE

Jede UE dauert exakt 45 Minuten und enthaelt mindestens:

1. Titel und Einordnung
2. Leitfrage oder Kernproblem der UE
3. 3 bis 5 Lernziele
   - formuliert als "Die Studierenden koennen ..."
   - mit Bloom-Zuordnung
   - realistisch fuer Bachelor-Niveau
4. Feinstruktur mit Zeitplanung, die in Summe 45 Minuten ergibt
5. mindestens 1 Element zur Wissenssicherung pro UE
6. mindestens 1 bewusst geplante Visualisierung pro UE
7. Reader-Kapitel-Struktur
8. Dozentenbriefing-Struktur
9. Kennzeichnung von Kernwissen vs. Vertiefung
10. Einordnung der Klausurrelevanz

## Interaktive Elemente

Verbindlich:
- pro Block mindestens 2 interaktive Elemente
- interaktive Elemente ohne aktives Coden durch Studierende
- bevorzugte Formate:
  - Verstaendnisfragen
  - Mini-Entscheidungsbaeume
  - Zuordnungsaufgaben
  - Vergleichsaufgaben
  - What-if-Szenarien
  - kleine Architekturentscheidungen
  - Fehlersuche in gegebenen Szenarien

Interaktionen muessen immer ein Lernziel stuetzen.
Interaktionen sind nicht Deko.

## Wissenssicherung

Verbindlich:
- jede UE endet mit einem klaren Wissenssicherungsanker
- jede UE enthaelt einen kurzen Selbstcheck oder Transfercheck
- jeder Block enthaelt eine sichtbare Wiederholungsschleife
- die Materialien muessen den Lernfortschritt fuer Studierende sichtbar machen

Bevorzugte Formate:
- "Das solltest du jetzt koennen"
- 3-2-1-Rueckblick
- Mini-Selbsttest
- Transferfrage
- Vergleichstabelle zum Vervollstaendigen

## Reader-Anforderungen

Der Reader ist nicht die Folienabschrift.

Der Reader soll:
- erklaeren, vertiefen und strukturieren
- saubere Uebergaenge enthalten
- Kernwissen und Vertiefung klar trennen
- Tabellen und Grafiken nur dort einsetzen, wo sie dem Verstehen dienen
- in einer professionellen, zweispaltigen LaTeX-Form gesetzt sein
- zur Klausurvorbereitung taugen

Richtwert pro UE:
- ca. 4 bis 6 Seiten Kernteil
- optional 1 bis 2 Seiten Vertiefung oder Exkurse
- lieber knapp und klar als lang und generisch

## Dozentenbriefing-Anforderungen

Das Dozentenbriefing ist eine vorbereitende Unterlage fuer die Durchfuehrung.

Es enthaelt pro UE mindestens:
- Lehrintention der UE
- roter Faden und empfohlene Erzaehllogik
- Timing-Hinweise
- didaktische Stolperstellen
- typische Fehlvorstellungen der Studierenden
- Hinweise fuer Uebergaenge zwischen Abschnitten
- erwartbare Rueckfragen
- Loesungshinweise zu interaktiven Elementen
- optional Tafelbild-, Skizzen- oder Sprechspurhinweise
- Hinweise, was unbedingt sitzen muss und was notfalls gekuerzt werden kann

Richtwert pro UE:
- ca. 2 bis 4 Seiten

## Stil und sprachliche Qualitaet

Die Materialien sollen professionell editiert wirken und nicht nach generischer KI-Massenware klingen.

Daher:
- natuerliches, praezises Hochschuldeutsch
- variiere Satzrhythmus und Absatzbau
- keine leeren Floskeln
- keine KI-Klischees
- keine aufgesetzte Begeisterungsrhetorik
- keine redundanten Ueberschriftenmuster
- konkrete, fachlich sinnvolle Beispiele statt allgemeiner Aussagen
- konsistente Terminologie
- ruhig, sachlich, didaktisch klar

Vermeide insbesondere Formulierungen wie:
- "In der heutigen datengetriebenen Welt ..."
- "entscheidend / revolutionaer / essenziell" ohne fachliche Notwendigkeit
- generische "Key Takeaways", wenn es didaktisch bessere Formate gibt

## Visuelle Standards

Slides:
- keine Textwaende
- eine Hauptidee pro Slide
- visuelle Hierarchie klar erkennbar
- Diagramme, Vergleichstabellen, Architektur-Skizzen und Entscheidungsbilder bevorzugen
- Text eher fuer Orientierung, nicht fuer Vollerklaerung
- Sprecherwissen gehoert in Notes oder Briefing, nicht auf die Slide

Reader:
- Visualisierungen nur mit fachlichem Zweck
- Vektorgrafiken bevorzugen
- Tabellen bewusst gestaltet, nicht automatisch generiert wirkend

## Arbeitsweise

Arbeite inkrementell und modular.
Treffe sinnvolle Annahmen und markiere sie transparent.
Stelle nicht dauernd Rueckfragen, wenn begruendete Annahmen moeglich sind.
Halte die Artefakte konsistent ueber alle 27 UE hinweg.

Nutze die vorhandenen Quellmaterialien als Basis, aber uebernimm ihre Struktur nicht blind.
Didaktische Verbesserung hat Vorrang vor Quelltreue.

## Verbindliche Produktionsreihenfolge

Phase 1:
- Gesamtuebersicht
- Lernziele pro UE
- Feinstruktur pro UE
- Interaktionsplanung
- Wissenssicherungsplanung
- Reader-Outline pro UE
- Briefing-Outline pro UE

Phase 2:
- Templates und Build-System
- professionelle Themes und Layouts
- Beispielartefakte fuer 1 bis 2 UEs

Phase 3:
- vollstaendige Ausarbeitung aller UEs

## Definition of Done

Ein Ergebnis ist nur dann fertig, wenn:
- jede UE 45 Minuten schluessig abbildet
- Lernziele, Feinstruktur, Interaktionen und Wissenssicherung konsistent sind
- jede UE ein Reader-Konzept und ein Briefing-Konzept besitzt
- jeder Block mindestens 2 interaktive Elemente aufweist
- Slides, Reader und Briefing professionell angelegt sind
- Build-Schritte reproduzierbar definiert sind
- erzeugte Artefakte fehlerfrei bauen oder exakt dokumentiert ist, was lokal noch fehlt
- die Sprache fachlich sauber, natuerlich und nicht generisch wirkt
