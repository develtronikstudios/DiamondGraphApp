<!-- diamondgraph-map:start 1.3.0 -->
## Code-Karte (graphify)

`graphify-out/` enthält eine Karte des Codes. Sie wird lokal gebaut und nicht committet. Fehlt sie
oder der Befehl `graphify`, einmal `bash tools/graphify/ready.sh` ausführen.
Immer noch nicht gefunden? `export PATH="$HOME/.local/bin:$PATH"`.

- Erst die Karte fragen, dann Quelldateien durchsuchen oder lesen:
  `graphify def NAME`, `graphify callers NAME`, `graphify callees NAME`, `graphify outline DATEI`,
  bei breiten Fragen `graphify query "<Frage>" --budget 1500`.
- Danach nur die Zeilen lesen, auf die sie zeigt. Widersprechen sich Karte und Datei, gilt die Datei.
- HTML, CSS und Markdown stehen nicht in der Karte; dort direkt suchen.
- Nach Code-Änderungen: `bash tools/graphify/build.sh`. `graphify-out/` nie committen.
<!-- diamondgraph-map:end -->
