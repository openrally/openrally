#!/bin/sh
set -eu
cd "$(dirname "$0")"

validate() {
    xmllint --nonet --noout --schema "$1" "$2"
}

for schema in openrally.xsd ../common/gpx-strict.xsd test_wrapper.xsd; do
    validate ../common/XMLSchema.xsd "$schema"
done
namespace=$(xmllint --xpath "string(/*/@targetNamespace)" openrally.xsd)
imported=$(xmllint --xpath "string(/*/*[@schemaLocation='openrally.xsd']/@namespace)" test_wrapper.xsd)
if [ "$namespace" != "$imported" ]; then
    echo "Wrapper imports $imported but schema declares $namespace" >&2
    exit 1
fi
validate test_wrapper.xsd example.gpx

# Change one known valid danger level. Only a schema rejection counts.
invalid=$(mktemp)
trap 'rm -f "$invalid"' EXIT
sed 's|<openrally:danger>3</openrally:danger>|<openrally:danger>4</openrally:danger>|g' example.gpx > "$invalid"
if validate test_wrapper.xsd "$invalid" 2>/dev/null; then
    echo "Expected danger level 4 to fail validation" >&2
    exit 1
else
    status=$?
    [ "$status" -eq 3 ] || exit "$status"
fi
echo "Invalid danger level rejected"
