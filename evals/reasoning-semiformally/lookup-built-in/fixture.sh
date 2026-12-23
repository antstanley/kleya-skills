cat > score.py <<'X'
class Score:
    def max(self, other):
        return "best"

    def best(self, a, b):
        return max(a, b)
X
