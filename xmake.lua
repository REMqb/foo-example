add_rules("mode.debug", "mode.release")

add_repositories("my-repo myrepo", {rootdir = os.scriptdir()})

add_requires("fmt ^11.0.0")
add_requires("libfoo-example1")

set_policy("package.sync_requires_to_deps", true)

--set_policy("package.resolve_depconflict", true) -- don't work
--add_requireconfs("**.fmt", {override = true, version = "11.2.0"})  -- don't work either

target("foo-example")
    set_kind("binary")
    add_files("src/*.cpp")
    add_packages("fmt")
    add_packages("libfoo-example1")
