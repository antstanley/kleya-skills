cat > days.py <<'X'
# day is date.weekday(): Monday is 0, Sunday is 6.
def is_weekend(day):
    return day > 5
X
cat > shop.py <<'X'
from days import is_weekend

def opening_hour(today):
    return 10 if is_weekend(today.weekday()) else 8
X
cat > saturday.patch <<'X'
--- a/days.py
+++ b/days.py
@@ -1,3 +1,3 @@
 # day is date.weekday(): Monday is 0, Sunday is 6.
 def is_weekend(day):
-    return day > 5
+    return day >= 5
X
