#!/bin/bash

# check if arg is empty
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
  # if arg exist
  PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
  # check if arg is element number
  if [[ $1 =~ ^[0-9]{1,10}$ ]]
  then
    number=$1
  elif [[ $1 =~ ^([A-Z][a-z]|[A-Z])$ ]]
  then
    # if arg not number, then symbol?
    number=$($PSQL "select atomic_number from elements where '$1' = symbol")
  else
    # if not symbol, the full name?
    number=$($PSQL "select atomic_number from elements where '$1' = name")
  fi

  name=$($PSQL "select name from elements where $number = atomic_number;")
  symbol=$($PSQL "select symbol from elements where $number = atomic_number;")
  type_id=$($PSQL "select type_id from properties where $number = atomic_number")
  mass=$($PSQL "select atomic_mass from properties where $number = atomic_number")
  melt_point=$($PSQL "select melting_point_celsius from properties where $number = atomic_number")
  boil_point=$($PSQL "select boiling_point_celsius from properties where $number = atomic_number")
  type=$($PSQL "select type from types where type_id = $type_id;")

  if [[ -z $name ]]
  then
    # if not found
    echo "I could not find that element in the database."
  else
    # if found
    echo "The element with atomic number $number is $name ($symbol). It's a $type, with a mass of $mass amu. Hydrogen has a melting point of $melt_point celsius and a boiling point of $boil_point celsius."
  fi

fi

