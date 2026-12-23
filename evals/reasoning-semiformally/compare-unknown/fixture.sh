cat > name.php <<'X'
<?php
function tidy(string $name): string {
    return $name;
}
X
cat > a.patch <<'X'
--- a/name.php
+++ b/name.php
@@ -2,3 +2,3 @@
 function tidy(string $name): string {
-    return $name;
+    return trim($name);
 }
X
cat > b.patch <<'X'
--- a/name.php
+++ b/name.php
@@ -2,3 +2,3 @@
 function tidy(string $name): string {
-    return $name;
+    return \Acme\Text\clean($name);
 }
X
