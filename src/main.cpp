// The Legend of Zelda: The Wind Waker (USA). The game's code is translated from the
// player's disc at first launch.
#include "gcrt/frontend.hpp"

int main(int argc, char** argv) {
    gcrt::GameInfo game{"The Wind Waker", 480, {}, "GZLE01.symbols.txt", "GZLE01.cfg"};
    return gcrt::run_frontend(game, argc, argv);
}
