#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
echo "Enter your username:"
read USERNAME

SECRET_NUMBER=$((RANDOM % 1000 + 1))
INFO=$($PSQL "SELECT games_played, best_game FROM users WHERE username = '$USERNAME'")

if [[ -z $INFO ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  INSERT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
else
  echo "$INFO" | while IFS="|" read PLAYED BEST
  do
    echo "Welcome back, $USERNAME! You have played $PLAYED games, and your best game took $BEST guesses."
  done
fi

echo -e "\nGuess the secret number between 1 and 1000:"
TRIES=0
while true
do
  read GUESS
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi
  ((TRIES++)) 
  if [[ $GUESS -eq $SECRET_NUMBER ]]
  then
    echo "You guessed it in $TRIES tries. The secret number was $SECRET_NUMBER. Nice job!"
    break
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done
  
UPDATE=$($PSQL "UPDATE users SET games_played = games_played + 1 WHERE username = '$USERNAME'")
CURRENT=$($PSQL "SELECT best_game FROM users WHERE username = '$USERNAME'")
if [[ -z $CURRENT || $TRIES -lt $CURRENT ]]
then
  BEST=$($PSQL "UPDATE users SET best_game = $TRIES WHERE username = '$USERNAME'")
fi