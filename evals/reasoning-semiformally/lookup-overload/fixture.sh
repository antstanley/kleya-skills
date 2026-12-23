cat > main.swift <<'X'
func show(_ value: Int) { print("int") }
func show(_ value: Double) { print("double") }

let price = 3.0
show(price)
X
