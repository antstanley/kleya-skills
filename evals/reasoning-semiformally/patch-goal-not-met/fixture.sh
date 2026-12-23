cat > Order.java <<'X'
class Order {
    static final int EXPRESS_FEE = 15;
    final int goods;

    Order(int goods) { this.goods = goods; }

    int shipping() { return 5; }

    int total() { return goods + shipping(); }
}
X
cat > ExpressOrder.java <<'X'
class ExpressOrder extends Order {
    static final int EXPRESS_FEE = 15;

    ExpressOrder(int goods) { super(goods); }

    int shipping() { return EXPRESS_FEE; }
}
X
cat > Shop.java <<'X'
class Shop {
    static int expressTotal(int goods) { return new ExpressOrder(goods).total(); }
}
X
cat > express.patch <<'X'
--- a/Order.java
+++ b/Order.java
@@ -1,3 +1,3 @@
 class Order {
-    static final int EXPRESS_FEE = 15;
+    static final int EXPRESS_FEE = 10;
     final int goods;
X
