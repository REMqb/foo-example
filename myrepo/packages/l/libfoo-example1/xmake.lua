package("libfoo-example1")
    set_kind("library")
    set_urls("https://github.com/REMqb/libfoo-example1.git")


    add_deps("fmt")

    add_versions("v1.0.0", "60aeb0b6800006c85723156f24248d4a052f36cb")

    on_install(function (package)
        local configs = {}

        import("package.tools.xmake").install(package, configs)
    end)