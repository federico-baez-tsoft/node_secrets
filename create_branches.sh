#!/bin/bash

# Script to create multiple branches with commits exposing random secrets

branches=("feature/secret1" "feature/secret2" "feature/secret3" "bugfix/exposed" "hotfix/token")
secrets=("AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY" "GITHUB_OAUTH=gho_1234567890abcdef1234567890abcdef" "DATABASE_URL=postgres://user:secretpass@localhost/db" "JWT_TOKEN=eyJfake.jwt.token.here" "STRIPE_SECRET_KEY=sk_test_abcdef1234567890abcdef1234567890")

for i in "${!branches[@]}"; do
    git checkout -b "${branches[$i]}"
    echo "${secrets[$i]}" > secret_$i.txt
    git add secret_$i.txt
    git commit -m "Add exposed secret in ${branches[$i]}"
done

git checkout master