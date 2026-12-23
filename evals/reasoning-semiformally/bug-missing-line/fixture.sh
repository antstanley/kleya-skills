cat > postage.c <<'X'
int postage(char size) {
    int cost = 0;
    switch (size) {
        case 'S': cost = 2; break;
        case 'M': cost = 4;
        case 'L': cost = 7; break;
    }
    return cost;
}
X
