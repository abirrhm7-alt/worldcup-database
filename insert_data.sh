#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

cat games.csv | while IFS=',' read year round winner opponent winner_goals opponent_goals

do 
    if [[ $year != "year" ]]
    then
    $PSQL "INSERT INTO teams (name) VALUES ('$winner')"
    $PSQL "INSERT INTO teams (name) VALUES ('$opponent')"
    team_id_win=$($PSQL "SELECT team_id FROM teams WHERE name='$winner'")
    team_id_opp=$($PSQL "SELECT team_id FROM teams WHERE name='$opponent'")
    $PSQL "INSERT INTO games (year, round, winner_goals, opponent_goals, winner_id, opponent_id) VALUES ($year, '$round', $winner_goals, $opponent_goals, $team_id_win, $team_id_opp)"
fi
done