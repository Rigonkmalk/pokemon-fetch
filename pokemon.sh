#!/bin/bash
# by discomanfulanito, optimized to support full pokemon lists
# for everyone — as code should be

POKEMON_LIST_PATH="/path/of/the/pokemon.txt"
# URL to your pokemon list (or local file path)
POKEMON_LIST_URL="${1:-$POKEMON_LIST_PATH}"

# Change with your fetcher
FETCHER="${FETCHER:-fastfetch}"

FETCHER_HEIGHT=$((($($FETCHER | wc -l) + 1) / 2))

# Extra settings
EXTRA_PADDING_H=2
EXTRA_PADDING_W=0

# Room for the sprite
WIDTH=38

# Load pokemon list from file or URL
load_pokemon_list() {
  if [[ $POKEMON_LIST_URL == http* ]]; then
    curl -s "$POKEMON_LIST_URL" | tr '\n' ' '
  else
    cat "$POKEMON_LIST_URL" | tr '\n' ' '
  fi
}

# Get random pokemon from the list
get_random_pokemon() {
  local pokemon_line=$(load_pokemon_list)
  local -a pokemon_array=($pokemon_line)
  echo "${pokemon_array[RANDOM % ${#pokemon_array[@]}]}"
}

# Gets a sprite via pokeget
sprite=$(pokeget "$(get_random_pokemon)" --hide-name)

# Gets sprite's height
height=$(echo "$sprite" | wc -l)

# Pad for vertical centering
pad_top=$((($FETCHER_HEIGHT - $height) / 2))
pad_top=$((pad_top + EXTRA_PADDING_H))

# Just for safety
if [ $pad_top -lt 0 ]; then
  pad_top=0
fi

# Gets sprite's sprite_width
sprite_width=0

# Iters sprite's lines
while IFS= read -r line; do
  # Gets line's width
  line_w=${#line}
  # Compare and Update sprite_width
  if ((line_w > sprite_width)); then
    sprite_width=$line_w
  fi
done <<<"$sprite"

# Real sprite_width (idk why the other is scaled)
sprite_width=$(((sprite_width + 35 - 1) / 35))

# Calculate the lateral padding
pad_lat=$((($WIDTH - sprite_width) / 2))
pad_lat=$((pad_lat + EXTRA_PADDING_W))

# Just for safety
if [ $pad_lat -lt 0 ]; then
  pad_lat=0
fi

# this may not work for your fetcher, check them all
echo "$sprite" | $FETCHER --file-raw - --logo-padding-top $pad_top --logo-padding-left $pad_lat --logo-padding-right $pad_lat
