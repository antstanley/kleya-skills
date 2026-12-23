cat > checkout.py <<'X'
from acme_tax import vat_rate

def total(amount, country):
    return amount + amount * vat_rate(country) / 100
X
cat > upper.patch <<'X'
--- a/checkout.py
+++ b/checkout.py
@@ -3,2 +3,2 @@
 def total(amount, country):
-    return amount + amount * vat_rate(country) / 100
+    return amount + amount * vat_rate(country.upper()) / 100
X
