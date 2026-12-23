#include "price.h"
#include <limits>
#include <iostream>
int main() {
    if (!tp_valid_price(1.25) || tp_valid_price(0.0) ||
        tp_valid_price(-1.0) ||
        tp_valid_price(std::numeric_limits<double>::infinity()) ||
        tp_valid_price(std::numeric_limits<double>::quiet_NaN())) {
        std::cerr << "price validation failed\n";
        return 1;
    }
    return 0;
}
