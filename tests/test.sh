#!/bin/bash

mkdir -p /logs/verifier

pytest /tests/test_outputs.py
status=$?

if [ $status -eq 0 ]; then
    echo "1.0" > /logs/verifier/reward.txt
else
    echo "0.0" > /logs/verifier/reward.txt
fi

cat > /logs/verifier/ctrf.json <<JSON
{
  "results": []
}
JSON

exit $status
