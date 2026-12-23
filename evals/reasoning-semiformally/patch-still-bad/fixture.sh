cat > average.rb <<'X'
# ratings are the stars of one product. A new product has none: [].
def average(ratings)
  ratings.sum / ratings.size
end
X
cat > page.rb <<'X'
require_relative "average"

def stars(product)
  "#{average(product[:ratings]).round(1)} stars"
end
X
cat > average.patch <<'X'
--- a/average.rb
+++ b/average.rb
@@ -2,3 +2,3 @@
 def average(ratings)
-  ratings.sum / ratings.size
+  ratings.sum.to_f / ratings.size
 end
X
