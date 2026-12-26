<!-- diamondgraph-map:start 1.1.0 -->
## Code map (graphify)

`graphify-out/` holds a map of the code. It is built locally and not committed. If it or the
`graphify` command is missing, run `bash tools/graphify/ready.sh` once.
Still not found? `export PATH="$HOME/.local/bin:$PATH"`.

- Ask the map before you search or read source files:
  `graphify def NAME`, `graphify callers NAME`, `graphify callees NAME`, `graphify outline FILE`,
  or for broad questions `graphify query "<question>" --budget 1500`.
- Then read only the lines it points to. If map and file disagree, the file is right.
- HTML, CSS and Markdown are not in the map; search those directly.
- After changing code: `bash tools/graphify/build.sh`. Never commit `graphify-out/`.
<!-- diamondgraph-map:end -->
