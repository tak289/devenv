#!/bin/bash
# Smoke test for the latex image: build a small PDF document.
set -euo pipefail
cd "$(mktemp -d)"

cat > hello.tex <<'EOF'
\documentclass[ngerman]{scrartcl}
\usepackage[T1]{fontenc}
\usepackage{babel,amsmath,tikz}
\begin{document}
Grüße: $a^2 + b^2 = c^2$ \tikz \draw (0,0) -- (1,1);
\end{document}
EOF
latexmk -pdf -interaction=nonstopmode -halt-on-error hello.tex > build.log || { tail -40 build.log; exit 1; }
test -s hello.pdf
gnuplot --version
echo "LaTeX works"
