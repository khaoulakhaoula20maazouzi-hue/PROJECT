#!/usr/bin/env bash

function get_file_count {
  echo $(ls -1 | wc -l)
}

function play_game {
  local file_count=$(get_file_count)
  local guess
  local attempts=0

  echo "Devinez le nombre de fichiers dans le répertoire actuel."

  while true; do
    read -p "Votre estimation : " guess
    ((attempts++))

    if [[ ! $guess =~ ^[0-9]+$ ]]; then
      echo "Veuillez entrer un nombre valide."
      continue
    fi

    if [[ $guess -lt $file_count ]]; then
      echo "Trop bas ! Essayez encore."
    elif [[ $guess -gt $file_count ]]; then
      echo "Trop haut ! Essayez encore."
    else
      echo "Félicitations ! Vous avez deviné le bon nombre ($file_count) en $attempts tentative(s)."
      break
    fi
  done
}

play_game