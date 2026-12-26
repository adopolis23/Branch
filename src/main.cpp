#include <iostream>

#include <SDL3/SDL.h>

auto main(int argc, char** argv) -> int
{

     if (!SDL_Init(SDL_INIT_VIDEO))
    {
        std::cout << SDL_GetError() << '\n';
        return -1;
    }

    std::cout << "SDL3 initialized successfully!\n";

    SDL_Quit();

    return EXIT_SUCCESS;
}
