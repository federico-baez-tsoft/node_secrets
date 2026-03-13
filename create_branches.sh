#!/bin/bash

# Script to create many branches with commits exposing random secrets

secret_types=("AWS_SECRET_ACCESS_KEY=" "GITHUB_OAUTH=gho_" "DATABASE_URL=postgres://user:" "JWT_TOKEN=eyJfake.jwt.token" "STRIPE_SECRET_KEY=sk_test_" "SLACK_TOKEN=xoxb-" "API_KEY=sk_live_" "password=")

num_branches=100

for i in $(seq 1 $num_branches); do
    type_index=$(( (i-1) % ${#secret_types[@]} ))
    random_suffix=$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c 8)
    secret="${secret_types[$type_index]}$random_suffix"
    
    git checkout -b "branch_$i"
    echo "$secret" > secret_$i.txt
    git add secret_$i.txt
    git commit -m "Add exposed secret in branch_$i"
done

git checkout master