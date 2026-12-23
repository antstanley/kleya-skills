cat > total.py <<'X'
def total(prices):
    result = 0
    for price in prices:
        result += price
    return result
X
cat > tidy.patch <<'X'
--- a/total.py
+++ b/total.py
@@ -1,5 +1,5 @@
 def total(prices):
     result = 0
     for price in prices:
         result += price
-    return result
+        return result
X
