# Default to pdflatex with SyncTeX enabled
$pdf_mode = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -synctex=1 %O %S';
$xelatex  = 'xelatex -interaction=nonstopmode -synctex=1 %O %S';
$lualatex = 'lualatex -interaction=nonstopmode -synctex=1 %O %S';

# Use Zathura as PDF previewer (auto-reloads on recompile)
$pdf_previewer = 'start zathura %O %S';
$preview_continuous_mode = 0;
