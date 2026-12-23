cat > tax.py <<'X'
# Adds twenty percent.
def with_tax(cents):
    return cents * 120 // 100
X
cat > comment.patch <<'X'
--- a/tax.py
+++ b/tax.py
@@ -1,3 +1,3 @@
-# Adds twenty percent.
+# Adds 20% VAT and rounds down.
 def with_tax(cents):
     return cents * 120 // 100
X
