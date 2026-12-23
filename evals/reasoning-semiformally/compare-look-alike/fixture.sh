cat > tags.py <<'X'
def add_tag(tag, tags=[]):
    tags.append(tag)
    return tags
X
cat > post.py <<'X'
from tags import add_tag

def new_post(tag):
    tags = []
    add_tag(tag, tags)
    return {"tags": tags}
X
cat > a.patch <<'X'
--- a/tags.py
+++ b/tags.py
@@ -1,3 +1,4 @@
-def add_tag(tag, tags=[]):
+def add_tag(tag, tags=None):
+    tags = tags or []
     tags.append(tag)
     return tags
X
cat > b.patch <<'X'
--- a/tags.py
+++ b/tags.py
@@ -1,3 +1,4 @@
-def add_tag(tag, tags=[]):
+def add_tag(tag, tags=None):
+    tags = [] if tags is None else tags
     tags.append(tag)
     return tags
X
