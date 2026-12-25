mkdir -p "$(dirname files.py)"
cat > files.py <<'X'
import os

BASE = "/srv/files"


def read_file(name):
    # NAME
    path = os.path.join(BASE, name)
    with open(path) as f:
        return f.read()
X
mkdir -p "$(dirname app.py)"
cat > app.py <<'X'
from files import read_file


def download(request):
    try:
        return read_file(request.args["name"])
    except (OSError, ValueError):
        return 404
X
mkdir -p "$(dirname contain.patch)"
cat > contain.patch <<'X'
--- a/files.py
+++ b/files.py
@@ -6,4 +6,5 @@
 def read_file(name):
-    # NAME
-    path = os.path.join(BASE, name)
+    path = os.path.realpath(os.path.join(BASE, name))
+    if os.path.commonpath([path, BASE]) != BASE:
+        raise PermissionError(name)
     with open(path) as f:
X
