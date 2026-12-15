-- Ancillary file to the paper "Rational surfaces in Verra fourfolds and their associated K3 surfaces" by G. Staglianò.
--
-- It downloads the versions of the Macaulay2 packages SpecialFanoFourfolds and
-- MultiprojectiveVarieties used in the paper. To use it, start Macaulay2 (version
-- 1.26.11 or newer) in an empty directory containing this file, type
--
--     load "downloadSFF.m2"
--
-- and follow the instructions on screen.

(() -> (
    v := s -> apply(separate("\\.",s),value);
    if v version#"VERSION" < v "1.26.11" then error "Macaulay2 version 1.26.11 or newer is required";
    url := "https://raw.githubusercontent.com/giovannistagliano/M2/development/M2/Macaulay2/packages/";
    tmp := temporaryFileName();
    makeDirectory tmp;
    runProgram(findProgram("curl","curl -h"),"-fLs -o utils.m2 " | url | "SpecialFanoFourfolds/utils.m2",RunDirectory=>tmp,RaiseError=>true,Verbose=>false);
    A := get(tmp | "/utils.m2");
    i := regex("updatePackage = method\\(\\);",A);
    j := regex("updatePackage String := [^\n]*",A);
    if i === null or j === null then error "unable to retrieve the download function";
    value replace("updatePackage","downloadSFF",substring(A,i#0#0,j#0#0 + j#0#1 - i#0#0));
    << "-- After the download, Macaulay2 will exit. Then restart it from the directory" << endl;
    << "--     " << currentDirectory() << endl;
    << "-- and type" << endl;
    << "--     needsPackage \"SpecialFanoFourfolds\"" << endl;
    << "--     store \"@\"    -- to load the examples of the paper" << endl;
    (value "downloadSFF")(currentDirectory(),url,{"SpecialFanoFourfolds","MultiprojectiveVarieties"});
))();
