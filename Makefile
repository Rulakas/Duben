# SPDX-License-Identifier: MIT
.PHONY: all clean
all:
	latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error -latexoption=-no-shell-escape -outdir=build main.tex
clean:
	latexmk -C -outdir=build main.tex
