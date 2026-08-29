#!/bin/bash
#Script that retrieves data from the periodic table database
PSQL="psql -U freecodecamp -d periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo Please provide an element as an argument.
  else
  ELEMENT_DATA=$($PSQL "SELECT atomic_number,symbol,name FROM elements WHERE symbol='$1' OR name='$1' OR atomic_number::text = '$1';")
  if [[ -z $ELEMENT_DATA ]]
  then
    echo I could not find that element in the database.
  else
    IFS="|" read -r ATOMIC_NUMBER SYMBOL NAME <<< $ELEMENT_DATA
    IFS="|" read -r TYPE ATOMIC_MASS MELTING_POINT_CELSIUS BOILING_POINT_CELSIUS <<<$($PSQL "SELECT type,atomic_mass,melting_point_celsius,boiling_point_celsius FROM properties INNER JOIN types ON properties.type_id = types.type_id WHERE atomic_number = $ATOMIC_NUMBER;")
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT_CELSIUS celsius and a boiling point of $BOILING_POINT_CELSIUS celsius."
fi
fi

#This is the end of the script. Merry christmas!
