cat > dates.rs <<'X'
pub fn is_december(month: u32) -> bool {
    month == 12
}
X
cat > leap.patch <<'X'
--- a/dates.rs
+++ b/dates.rs
@@ -1,3 +1,7 @@
 pub fn is_december(month: u32) -> bool {
     month == 12
 }
+
+pub fn is_leap(year: u32) -> bool {
+    year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
+}
X
