$pdf_mode = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -synctex=1 %O %S';
$bibtex_use = 0;
$clean_ext = 'synctex.gz synctex.gz(busy) %R.ist %R.bbl %R.blg %R.mtc* %R.maf';
# Prefer build/ when -outdir is passed by the recipe; keep root builds working too.
