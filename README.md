# SpecialFanoFourfoldsExamples

Archives of examples for the Macaulay2 package SpecialFanoFourfolds.

To download and import the default archive, run:

    store "@"

from within Macaulay2. To import a local archive, run:

    store "<archive-name>"

Note that importing an archive replaces the contents of the local archive.

## Updating the packages

The versions of SpecialFanoFourfolds and MultiprojectiveVarieties
included in the Macaulay2 distribution may be older than those required
by the archive. The file [downloadSFF.m2](downloadSFF.m2) downloads the latest versions
of both packages from the development branch of the author's fork of the
Macaulay2 repository (https://github.com/giovannistagliano/M2). Macaulay2 1.26.11 or newer is
required. Start Macaulay2 in an empty directory containing the file and
run:

    load "downloadSFF.m2"

Then follow the instructions on screen.
