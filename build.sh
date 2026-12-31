#!/usr/bin/sh
set -eu
test -f project3
grep -p "Jenkins CI Lab Dashboard" project3.html
tar -czf project3.tar.gz project3.html
echo "Build and Validation completed"
