add_rules("mode.releasedbg")
add_rules("plugin.compile_commands.autoupdate")
add_requires("openssl")
add_requires("zlib")

target("rtmp")
    add_packages("openssl", "zlib")
    set_kind("shared")
    add_files("librtmp/*.c")
    add_includedirs("librtmp")
    add_defines("RTMPDUMP_VERSION=\"v2.4\"")

function config_target(name) 
    set_kind("shared")
    add_files(string.format("%s.c", name))
    add_defines("RTMPDUMP_VERSION=\"v2.4\"")
    add_deps("rtmp")
end

target("rtmpdump")
    config_target("rtmpdump")

target("rtmpgw")
    config_target("rtmpgw")
    add_files("thread.c")

target("rtmpsrv")
    config_target("rtmpsrv")
    add_files("thread.c")

target("rtmpsuck")
    config_target("rtmpsuck")
    add_files("thread.c")
