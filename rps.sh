

#!/bin/bash

# Bash Battle: Rock, Paper, Scissors

# Initialize scores and statistics
player_score=0
computer_score=0
ties=0
total_games=0

# Terminal colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
RESET='\033[0m'

# Welcome the player
echo "========================================"
echo "     🪨 📄 ✂️ BASH BATTLE! ✂️ 📄 🪨"
echo "========================================"
echo "Welcome to Rock, Paper, Scissors!"
echo "Can you defeat the computer?"

# Main game loop
while true
do
    echo ""
    echo "Choose your weapon!"
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    echo "Q) Quit"

    # Get player input
    read -r -p "Your choice: " choice || break

    # Determine the player's weapon
    case "$choice" in
        1) player="Rock" ;;
        2) player="Paper" ;;
        3) player="Scissors" ;;
        q|Q) break ;;
        *)
            echo "Invalid choice! Please try again."
            continue
            ;;
    esac

    # Generate a random computer choice
    random=$((RANDOM % 3 + 1))

    case "$random" in
        1) computer="Rock" ;;
        2) computer="Paper" ;;
        3) computer="Scissors" ;;
    esac

    # Display both choices
    echo ""
    echo "You chose: $player"
    echo "Computer chose: $computer"

    total_games=$((total_games + 1))

    # Determine the winner
    if [[ "$player" == "$computer" ]]; then

        echo -e "${YELLOW}It's a tie!${RESET}"
        echo "Computer: Great minds think alike."
        ties=$((ties + 1))

    elif [[ "$player" == "Rock" && "$computer" == "Scissors" ]] ||
         [[ "$player" == "Paper" && "$computer" == "Rock" ]] ||
         [[ "$player" == "Scissors" && "$computer" == "Paper" ]]; then

        echo -e "${GREEN}YOU WIN!${RESET}"
        echo "Computer: You got lucky!"
        player_score=$((player_score + 1))

    else

        echo -e "${RED}COMPUTER WINS!${RESET}"
        echo "Computer: Humans are so predictable."
        computer_score=$((computer_score + 1))

    fi

    # Display current scores
    echo ""
    echo "---------- SCORE ----------"
    echo "You: $player_score"
    echo "Computer: $computer_score"
    echo "Ties: $ties"
    echo "---------------------------"

done

# Calculate win percentage
if [[ $total_games -gt 0 ]]; then
    win_percentage=$(awk -v wins="$player_score" -v total="$total_games" 'BEGIN {printf "%.1f", wins / total * 100}')
else
    win_percentage=0
fi

# Display final statistics
echo ""
echo "========================================"
echo "             FINAL RESULTS"
echo "========================================"
echo "Total games: $total_games"
echo "Your wins: $player_score"
echo "Computer wins: $computer_score"
echo "Ties: $ties"
echo "Win percentage: $win_percentage%"

# Announce the overall winner
if [[ $player_score -gt $computer_score ]]; then
    echo -e "${GREEN}You defeated the computer!${RESET}"
elif [[ $computer_score -gt $player_score ]]; then
    echo -e "${RED}The computer defeated you!${RESET}"
else
    echo -e "${YELLOW}The battle ended in a tie!${RESET}"
fi

echo "Thanks for playing Bash Battle!"
