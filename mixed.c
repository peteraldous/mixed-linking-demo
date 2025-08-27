#include <stdio.h>
#include "static.h"
#include "shared.h"

int main() {
    int x = 3;
    printf("%d\n", f(g(x)));
}
