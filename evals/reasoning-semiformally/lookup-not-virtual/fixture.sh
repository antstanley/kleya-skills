cat > pets.h <<'X'
struct Animal {
    const char* name() { return "animal"; }
};

struct Dog : Animal {
    const char* name() { return "dog"; }
};
X
cat > main.cpp <<'X'
#include <cstdio>
#include "pets.h"

int main() {
    Dog dog;
    Animal* pet = &dog;
    std::puts(pet->name());
}
X
