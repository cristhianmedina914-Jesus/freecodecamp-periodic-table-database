#! /bin/bash
# AI-assisted command-line lookup; all facts come from the project database.
PSQL="psql -X --username=freecodecamp --dbname=periodic_table -q -t --no-align -c"
if [[ $# -eq 0 ]]; then
  echo 'Please provide an element as an argument.'
  exit 0
fi
if [[ $1 =~ ^[0-9]+$ ]]; then
  FILTER="e.atomic_number=$1"
else
  ARG=$(printf '%s' "$1" | sed "s/'/''/g")
  FILTER="e.symbol='$ARG' OR e.name='$ARG'"
fi
ELEMENT=$($PSQL "SELECT e.atomic_number,e.symbol,e.name,t.type,p.atomic_mass,p.melting_point_celsius,p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id) WHERE $FILTER") || exit 1
if [[ -z $ELEMENT ]]; then
  echo 'I could not find that element in the database.'
  exit 0
fi
IFS='|' read -r NUMBER SYMBOL NAME TYPE MASS MELTING BOILING <<< "$ELEMENT"
printf "The element with atomic number %s is %s (%s). It's a %s, with a mass of %s amu. %s has a melting point of %s celsius and a boiling point of %s celsius.\n" "$NUMBER" "$NAME" "$SYMBOL" "$TYPE" "$MASS" "$NAME" "$MELTING" "$BOILING"
