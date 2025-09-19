#!/bin/bash

# Check if arg is givin
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# init PSQL var
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# get atomic number
if [[ $1 =~ ^[0-9]+$ ]]
then
  number=$1
elif [[ $1 =~ ^([A-Z][a-z]|[A-Z])$ ]]
then
  number=$($PSQL "SELECT atomic_number FROM elements WHERE symbol = '$1';")
else
  number=$($PSQL "SELECT atomic_number FROM elements WHERE LOWER(name) = LOWER('$1');")
fi

# check if num exist
if [[ -z $number ]]
then
  echo "I could not find that element in the database."
  exit
fi

# get values
name=$($PSQL "SELECT name FROM elements WHERE atomic_number = $number;")
symbol=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $number;")
type_id=$($PSQL "SELECT type_id FROM properties WHERE atomic_number = $number;")
mass=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $number;")
melt_point=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $number;")
boil_point=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $number;")
type=$($PSQL "SELECT type FROM types WHERE type_id = $type_id;")

# if name exist, rest exist, so give output
if [[ -z $name ]]
then
  echo "I could not find that element in the database."
else
  echo "The element with atomic number $number is $name ($symbol). It's a $type, with a mass of $mass amu. $name has a melting point of $melt_point celsius and a boiling point of $boil_point celsius."
fi
