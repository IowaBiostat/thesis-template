# Build with LuaLaTeX via latexmk, which runs bibtex and reruns LuaLaTeX as
# many times as needed. Settings are in .latexmkrc, so running `latexmk`
# directly does the same thing. Output, including the PDF, goes in build/.

.PHONY: thesis clean

thesis:
	latexmk thesis.tex

clean:
	rm -rf build
