#include <fstream>
#include <iostream>
#include <string>

int main(int argc, char* argv[]) {
    const std::string path = (argc > 1) ? argv[1] : "input.txt";

    std::ifstream in(path, std::ios::in | std::ios::binary);
    if (!in.is_open()) {
        std::cerr << "Error: could not open file '" << path << "'\n";
        return 1;
    }

    if (!(std::cout << in.rdbuf())) {
        std::cerr << "Error: failed while writing to stdout\n";
        return 1;
    }

    return 0;
}