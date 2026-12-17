#include <format>
#include <iostream>
#include <vector>

#include "core.hpp"

int main() {
    std::vector<double> prices{101.2, 100.8, 102.5, 103.1};
    std::cout << std::format("mean = {:.3f}\n", mean(prices));
    return 0;
}
