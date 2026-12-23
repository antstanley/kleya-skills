cat > bill.go <<'X'
package shop

func Bill(cents int) int {
	return round(cents)
}
X
cat > cash.go <<'X'
package shop

func round(cents int) int { return (cents + 5) / 10 * 10 }
X
