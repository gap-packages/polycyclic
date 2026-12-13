##  this creates the documentation, needs: GAPDoc and AutoDoc packages, pdflatex
##  
##  Call this with GAP from within the package directory.
##

if fail = LoadPackage("AutoDoc", ">= 2016.01.21") then
    Error("AutoDoc 2016.01.21 or newer is required");
fi;

AutoDoc(rec(
    scaffold := rec(
        includes := [
            "preface.xml",
            "intro.xml",
            "collect.xml",
            "defins.xml",
            "basics.xml",
            "libraries.xml",
            "methods.xml",
            "cohom.xml",
            "matreps.xml",
        ],
        appendix := [ "appendix.xml" ],
        bib := "polycyclicbib.xml",
        entities := rec(
            Polycyclic := "<Package>Polycyclic</Package>",
            AClib := "<Package>AClib</Package>",
            Alnuth := "<Package>Alnuth</Package>",
            Cryst := "<Package>Cryst</Package>",
            Polenta := "<Package>Polenta</Package>",
        ),
    ),
));
