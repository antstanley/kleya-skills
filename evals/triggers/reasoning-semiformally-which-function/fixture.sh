. "$(dirname "${BASH_SOURCE[0]}")/../../_fixtures/shop.sh"
printf 'import { checkout } from "./checkout.js";\nexport function total(cart) { return checkout(cart); }\n' > src/cart.js
