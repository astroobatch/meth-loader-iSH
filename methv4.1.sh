#!/bin/sh
# Methamphetamine Loader for iSH - Simple Colors (Blue & Red)

HISTORY_FILE=~/.meth_loader_history

# Create history file if it doesn't exist
touch $HISTORY_FILE

# Function to print ASCII logo
print_logo() {
    echo "==================================="
    echo "   Methamphetamine Loader for iSH"
    echo "==================================="
    echo "Type 'help' for commands, 'exit' to quit."
}

# Print logo
clear
print_logo

# Main terminal loop
while true; do
    # Blue directory, red prompt
    printf "\033[1;31mMethLoader:\033[0m \033[1;34m%s\033[0m $ " "$(pwd)"
    
    # Read user input
    read cmd
    [ -z "$cmd" ] && continue
    
    # Save to history
    echo "$cmd" >> $HISTORY_FILE

    # Custom commands
    case "$cmd" in
        exit)
            echo "Exiting Methamphetamine Loader..."
            break
            ;;
        help)
            echo "Methamphetamine Loader commands:"
            echo "  help       - Show this help message"
            echo "  history    - Show command history"
            echo "  myproject  - Go to your project folder"
            ;;
        history)
            cat $HISTORY_FILE
            ;;
        myproject)
            mkdir -p ~/myproject
            cd ~/myproject || continue
            echo "Now in ~/myproject"
            ;;
        *)
            # Execute normal commands
            eval "$cmd"
            ;;
    esac
done
