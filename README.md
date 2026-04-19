# Big Data Storage – Lecture Materials

Dieses Repository enthält die vollständigen Lehrmaterialien für die Vorlesung **„Big Data Storage“** (Bachelor-Niveau, DHBW).

Der Fokus liegt auf dem Verständnis von Speicher- und Verarbeitungssystemen in modernen Datenarchitekturen – nicht auf Tools, sondern auf Konzepten, Einordnung und Anwendung.

---

## 🎯 Ziel der Vorlesung

Studierende sollen:

- zentrale Big-Data-Speichersysteme verstehen (HDFS, Object Store, HBase)
- Verarbeitungsmodelle einordnen (MapReduce, Spark)
- Architekturen lesen und analysieren können
- Systeme situativ auswählen und begründen
- klausurtypische Aufgaben strukturiert lösen

---

## 🧱 Struktur des Repositories

examples/
  UE01/
  ...
  UE27/

release/
  slides/
  reader/
  briefing/

templates/
assets/

---

## 📚 Inhalte

Für jede Unterrichtseinheit (UE01–UE27):

- Slides
- Reader
- Briefing

---

## ⚙️ Build

sudo apt install latexmk texlive-latex-extra texlive-fonts-recommended texlive-pictures texlive-lang-german

for d in examples/UE*; do
  ue=$(basename "$d")
  (cd "$d" && latexmk -pdf slides.tex)
  (cd "$d" && latexmk -pdf reader.tex)
  (cd "$d" && latexmk -pdf briefing.tex)
  mv "$d/slides.pdf" "$d/${ue}_slides.pdf"
  mv "$d/reader.pdf" "$d/${ue}_reader.pdf"
  mv "$d/briefing.pdf" "$d/${ue}_briefing.pdf"
done

---

## 👤 Autor

Alec Sproten
