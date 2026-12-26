workspace "TipsBranch"
    architecture "x86_64"
    configurations { "Debug", "Release" }

SDL_DIR = "vendor/SDL"
SDL_BUILD_DIR = "vendor/SDL/build"
SDL_INSTALL_DIR = "vendor/SDL/install"

project "Branch"
    kind "ConsoleApp"
    language "C++"
    cppdialect "C++23"

    targetdir "bin/%{cfg.buildcfg}"
    objdir "bin-int/%{cfg.buildcfg}"

    files {
        "src/**.h",
        "src/**.cpp",
    }

    includedirs {
        "src",
        SDL_INSTALL_DIR .. "/include"
    }

    libdirs {
        SDL_INSTALL_DIR .. "/lib"
    }

    links {
        "SDL3"
    }

     postbuildcommands {
         -- "cp bin/%{cfg.buildcfg}/%{cfg.buildtarget.name} ./",
        '{COPYFILE} "vendor/SDL/install/lib/libSDL3.so" "%{cfg.targetdir}/libSDL3.so"'
    }

    prebuildcommands {
        'mkdir -p vendor/SDL/install',
        'cmake -S ' .. SDL_DIR ..
        ' -B ' .. SDL_BUILD_DIR ..
        ' -DCMAKE_INSTALL_PREFIX=' .. SDL_INSTALL_DIR ..
        ' -DSDL_SHARED=ON' ..
        ' -DSDL_STATIC=OFF' ..
        ' -DSDL_TESTS=OFF' ..
        ' -DSDL_EXAMPLES=OFF',

        'cmake --build ' .. SDL_BUILD_DIR ..
        ' --config %{cfg.buildcfg} --parallel',

        'cmake --install ' .. SDL_BUILD_DIR ..
        ' --config %{cfg.buildcfg}'
    }

    filter "configurations:Debug"
        defines { "DEBUG" }
        symbols "On"

    filter "configurations:Release"
        defines { "NDEBUG" }
        optimize "On"

    filter "system:windows"
        links {
            "opengl32"
        }

    filter "system:linux"
        links {
            "GL",
            "pthread",
            "dl"
        }
