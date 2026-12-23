for i in $(seq 40); do
  printf 'from adult import is_adult\n\ndef rule_%s(person):\n    return is_adult(person["age"])\n' "$i" > "rule_$i.py"
done
cat > adult.py <<'X'
def is_adult(age):
    return age > 18
X
cat > adult.patch <<'X'
--- a/adult.py
+++ b/adult.py
@@ -1,2 +1,2 @@
 def is_adult(age):
-    return age > 18
+    return age >= 18
X
