#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# si no hay argumento
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi
INPUT=$1
# detectar tipo de input
if [[ $INPUT =~ ^[0-9]+$ ]]
then
  QUERY="atomic_number=$INPUT"
else
  QUERY="symbol='$INPUT' OR name='$INPUT'"
fi

RESULT=$($PSQL "
SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius
FROM elements
JOIN properties USING(atomic_number)
JOIN types USING(type_id)
WHERE $QUERY;
")

# si no encontró nada
if [[ -z $RESULT ]]
then
  echo "I could not find that element in the database."
  exit
fi

# parsear resultado
IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELT BOIL <<< $RESULT

# output EXACTO pedido por FCC
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."