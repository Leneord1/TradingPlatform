#include "price.h"
#include <math.h>
int tp_valid_price(double price) {
    return isfinite(price) && price > 0.0;
}
