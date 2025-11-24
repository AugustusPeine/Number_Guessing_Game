#!/bin/bash

#Connect to database
PSQL="psql --username=freecodecamp --dbname=guess -t --no-align -c"

#Get username from user
echo "Enter your username:"
read USERNAME

#Save info about user to variable
INFO=$($PSQL "SELECT id, games_played, best_game FROM users WHERE username='$USERNAME'")

#If user is not found
if [[ $INFO == "" ]]
then
  #Tell user they're new and insert their name and resave their info
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  INSERT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  INFO=$($PSQL "SELECT id, games_played, best_game FROM users WHERE username='$USERNAME'")

#If user is found display their formatted info
else
  USER_ID=$(echo "$INFO" | cut -d '|' -f1)
  GAMES_PLAYED=$(echo "$INFO" | cut -d '|' -f2)
  BEST_GAME=$(echo "$INFO" | cut -d '|' -f3)
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

#Save user's info to variables
USER_ID=$(echo "$INFO" | cut -d '|' -f1)
GAMES_PLAYED=$(echo "$INFO" | cut -d '|' -f2)
BEST_GAME=$(echo "$INFO" | cut -d '|' -f3)

#Create variable to hold random number and tell user and track guesses with variable
NUMBER=$(( RANDOM % 1000 + 1 ))
echo "Guess the secret number between 1 and 1000:"
GUESS_NUMBER=0

#Make loop to continue asking user for guess until they get the number right
while true
do

  #Save input to variable
  read GUESS

  #If the inputted geuss is not a number tell user and continue loop
  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  #Add one to guess amount
  (( GUESS_NUMBER++ ))

  #If the input matches the random number end the loop
  if (( GUESS == NUMBER ))
  then
    break

  #Else if the guess is bigger than the random number tell user otherwise tell them the number is higher than their guess
  elif (( GUESS > NUMBER ))
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done

#Isert game into games table
GAME_INSERTION=$($PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $GUESS_NUMBER)")

#Increase games played by one
GAMES_UPDATE=$($PSQL "UPDATE users SET games_played = games_played + 1 WHERE id=$USER_ID")

#Update user's best game if needed
if (( BEST_GAME == 0 || GUESS_NUMBER < BEST_GAME ))
then
  BEST_UPDATE=$($PSQL "UPDATE users SET best_game=$GUESS_NUMBER WHERE id=$USER_ID")
fi

#Tell user results
echo "You guessed it in $GUESS_NUMBER tries. The secret number was $NUMBER. Nice job!"
