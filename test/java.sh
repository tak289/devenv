#!/bin/bash
# Smoke test for the java image: compile and run a program with the expected JDK, start Maven.
set -euo pipefail
cd "$(mktemp -d)"

cat > Hello.java <<'EOF'
public class Hello {
    public static void main(String[] args) {
        System.out.println(Runtime.version().feature());
    }
}
EOF
javac Hello.java
version="$(java Hello)"
echo "Java $version works"
[ "$version" = "$JAVA_VERSION" ]
mvn --version
