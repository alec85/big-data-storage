# Build Instructions

## Voraussetzungen
- Quarto (fuer Reveal.js Slides)
- LaTeX (pdflatex) fuer Reader und Briefing

Optional:
- Make

## Kommandos

```bash
make -f build/Makefile validate
make -f build/Makefile build-sample
make -f build/Makefile build-examples
make -f build/Makefile build-all
```

## Hinweise
- `validate` prueft nur das Vorhandensein zentraler Schluessel in den YAML-Dateien.
- `build-sample` rendert die Templates und legt Ausgaben in `build/out` ab.
- `build-examples` baut UE01/UE02 Beispielartefakte und legt Ausgaben in `build/out` ab.
- `build-all` ist aktuell auf Templates beschraenkt und dient als Platzhalter fuer Phase 2/3.

## Typische Fehler
- `quarto: command not found` -> Quarto fehlt.
- `pdflatex: command not found` -> LaTeX-Distribution fehlt.
- `attempt to write a readonly database` -> Quarto-Cache in dieser Umgebung nicht beschreibbar. Workaround: Quarto mit beschreibbarem Cache starten. Das Makefile setzt `HOME`, `XDG_CACHE_HOME`, `DENO_DIR` und `QUARTO_CACHE_DIR` auf `/tmp`.
