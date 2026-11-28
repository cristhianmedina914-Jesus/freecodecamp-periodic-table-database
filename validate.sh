#! /bin/bash
set -e
[[ $(./element.sh) == 'Please provide an element as an argument.' ]]
expected="The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius."
for key in 1 H Hydrogen; do [[ $(./element.sh "$key") == "$expected" ]]; done
[[ $(./element.sh UnknownElement) == 'I could not find that element in the database.' ]]
[[ $(./element.sh 1000) == 'I could not find that element in the database.' ]]
echo 'Lookup validation passed.'
