cat > shop.go <<'X'
package shop

import "acme.dev/stock"

func InStock(name string) bool {
	return stock.Count(name) > 0
}
X
