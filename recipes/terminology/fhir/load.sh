#!/bin/sh
# Wait for the FHIR server, then store each <Type>-<id>.json in this folder at
# <server>/<Type>/<id>, so the site can ask for it by that id.
set -e
server=http://fhir:8080/fhir
until curl -sf -o /dev/null "$server/metadata"; do
  echo "waiting for the FHIR server"
  sleep 5
done
for f in /fhir/*.json; do
  name=$(basename "$f" .json)
  type=${name%%-*}
  id=${name#*-}
  curl -sf -X PUT -H 'Content-Type: application/fhir+json' --data-binary @"$f" \
    "$server/$type/$id" -o /dev/null
  echo "loaded $type/$id"
done
