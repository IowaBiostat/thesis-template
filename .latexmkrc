# latexmk settings: build thesis.tex with LuaLaTeX (required for PDF tagging)
@default_files = ('thesis.tex');
$pdf_mode = 4;
$dvi_mode = 0;
$postscript_mode = 0;
$bibtex_use = 2;

# Put the PDF and all auxiliary files (.aux, .log, ...) in build/
$out_dir = 'build';

# Don't stop at errors waiting for input; report errors as file:line
set_tex_cmds('-interaction=nonstopmode -file-line-error %O %S');
