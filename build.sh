set -eu
test -f project3.html
grep -q "Jenkins CI Lab Dashboard" project3.html
tar -czf project3.tar.gz project3.html
echo "Build and Validation completed"
