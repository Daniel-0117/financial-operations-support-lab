#! /bin/bash
set -eu -o pipefail

DB="fosl_test"
SF="tests/should_fail"
SP="tests/should_pass"

echo "========================Test_Runner================================="
scripts/rebuild.sh "$DB" > /dev/null

echo "--------testing failing files--------"
for t in "$SF"/*.sql
do
    name=$(basename "$t" .sql)
    expected=$(head -n 1 "$t" | cut -d ' ' -f 3)
    echo "$name ===> $expected"
    if  output=$(psql -Xq -v ON_ERROR_STOP=1 -d "$DB" -f "$t" 2>&1); then
        echo 'Fail, bad rows were accepted ---> chaos prevailed'
        echo '--------'
    elif [[ "$output" != *"$expected"* ]]; then
        echo "$output"
        echo 'FAIL, tests do not match expected titles -----> lawless was born from carelessness'
        echo '---------'

    else
        echo 'PASS ---> law prevailed, psql failed injection'
        echo '----------'
    fi


done

echo "--------Testing Passing Files----------"
for t in "$SP"/*.sql
do
    name=$(basename "$t" .sql)
    echo "$name ===> should be accepted"
    if output=$(psql -Xq -v ON_ERROR_STOP=1 -d "$DB" -f "$t" 2>&1); then
        echo 'PASS ---> All is well in the kingdom'
        echo '----------'
    else
        echo "$output"
        echo 'FAIL ---> Despite all our tests we have failed'
        echo '----------'
    fi
done