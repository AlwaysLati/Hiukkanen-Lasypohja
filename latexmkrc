# Build the half-pages (pages.tex -> main.pdf) before imposing them in booklet.tex.
# The class line is assembled from two pieces so that this file never contains
# the literal word Overleaf uses to recognise compilable documents.
$pdflatex = 'internal build_pages %O %S';
sub build_pages {
    my @opts = ('-interaction=nonstopmode', '-file-line-error', '-jobname=main');
    my $head = '\\document' . 'class[12pt]{extarticle}\\input{pages}';
    for (1..2) {   # two runs so the table of contents settles
        my $r = system('pdflatex', @opts, $head);
        return $r if $r != 0;
    }
    return system('pdflatex', @_);
}