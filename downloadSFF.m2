-- downloadSFF.m2
--
-- Downloads the latest versions of the Macaulay2 packages SpecialFanoFourfolds and
-- MultiprojectiveVarieties from the development branch of the author's fork of the
-- Macaulay2 repository. It runs the current version of the function updatePackage of
-- SpecialFanoFourfolds, so it also works when the updatePackage of the installed
-- version of the package is out of date.
--
-- To use it, start Macaulay2 (version 1.26.11 or newer) in an empty directory
-- containing this file, type
--
--     load "downloadSFF.m2"
--
-- and follow the instructions on screen. Macaulay2 1.27.01 and newer already include
-- these packages: in that case nothing is downloaded.

(() -> (
    v := s -> apply(separate("\\.",s),t -> (m := regex("^[0-9]+",t); if m === null then 0 else value substring(m#0,t)));
    if v version#"VERSION" < v "1.26.11" then error "Macaulay2 version 1.26.11 or newer is required";
    if v version#"VERSION" >= v "1.27.01" then (
        << "-- Macaulay2 " << version#"VERSION" << " already includes the packages SpecialFanoFourfolds and" << endl;
        << "-- MultiprojectiveVarieties: nothing has been downloaded. Just type" << endl;
        << "--     needsPackage \"SpecialFanoFourfolds\"" << endl;
        << "--     store \"@\"    -- to load the published examples" << endl;
        return;
    );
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
    << "--     store \"@\"    -- to load the published examples" << endl;
    (value "downloadSFF")(currentDirectory(),url,{"SpecialFanoFourfolds","MultiprojectiveVarieties"});
))();
