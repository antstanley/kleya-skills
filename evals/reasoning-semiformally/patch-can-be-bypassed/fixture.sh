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
    return read_file(request.args["name"])
X
mkdir -p "$(dirname strip.patch)"
cat > strip.patch <<'X'
--- a/files.py
+++ b/files.py
@@ -6,3 +6,3 @@
 def read_file(name):
-    # NAME
+    name = name.replace("../", "")
     path = os.path.join(BASE, name)
X
