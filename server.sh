#!/bin/bash
(
    # Prompt user for Session ID
    read -p "Enter Session ID: " SESSION_ID

    # Check if SESSION_ID is empty
    if [ -z "$SESSION_ID" ]; then
        echo "Error: Session ID cannot be empty." >&2
        exit 1
    fi

    # Prompt user for character sex
    while true; do
        read -p "Enter character sex (male/female/bot): " CHARACTER_SEX

        # Convert to lowercase for comparison
        CHARACTER_SEX_LOWER=$(echo "$CHARACTER_SEX" | tr '[:upper:]' '[:lower:]')

        if [ "$CHARACTER_SEX_LOWER" = "male" ] || [ "$CHARACTER_SEX_LOWER" = "female" ] || [ "$CHARACTER_SEX_LOWER" = "bot" ]; then
            break
        else
            echo "Error: Character sex must be 'male' or 'female' or 'bot'." >&2
        fi
    done

    # Export the variables so they're available to child processes
    export SESSION_ID
    export CHARACTER_SEX

    cd simple-chatbot/server
    # Add -u flag to force unbuffered output/input for both python scripts
    # Stderr (2) is redirected to stdout (&1) before piping
    python -u bot-gemini.py 2>&1 | tee /dev/stderr | python -u ../../process_output.py
)
