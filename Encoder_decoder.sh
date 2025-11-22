
#!/bin/bash

# --- Base64 Encoding/Decoding Utility (Reversible Obfuscation) ---

# Function to display error messages and exit
function error_exit {
    echo "Error: $1" 1>&2
    exit 1
}

# Function to get file paths and ensure they exist
function get_paths {
    local prompt_type=$1
    local input_path_var=$2
    local output_path_var=$3

    # Get input file path
    read -p "Enter the full path to the INPUT file to $prompt_type: " $input_path_var
    if [ ! -f "${!input_path_var}" ]; then
        error_exit "Input file not found at: ${!input_path_var}"
    fi

    # Get output file path
    read -p "Enter the full path for the OUTPUT file (will be created/overwritten): " $output_path_var
    if [ -z "${!output_path_var}" ]; then
        error_exit "Output file path cannot be empty."
    fi

    # --- Ensure output path is not an existing directory ---
    if [ -d "${!output_path_var}" ]; then
        error_exit "Output path cannot be a directory (${!output_path_var}). Please specify a full filename for the output (e.g., ${!output_path_var}/new_file.txt)."
    fi
}

# 1. Encode a file to Base64 (Obfuscation)
function encode_to_base64 {
    local INPUT_FILE=""
    local OUTPUT_FILE=""

    echo ""
    echo "--- Option 1: Encode TO Base64 ---"

    get_paths "encode to Base64" INPUT_FILE OUTPUT_FILE

    echo "Encoding '$INPUT_FILE' to Base64, saving as '$OUTPUT_FILE'..."

    # Perform the Base64 encoding - FIXED: Using shell redirection (>) instead of -o
    # This line is the only one that changed from the failing version:
    if base64 "$INPUT_FILE" > "$OUTPUT_FILE"; then
        echo ""
        echo "✅ SUCCESS: File content successfully encoded to Base64 (obfuscated)."
        echo "Output saved to: $OUTPUT_FILE"
    else
        error_exit "Encoding failed. Check your input file permissions."
    fi
}

# 2. Decode a file from Base64 (Reversion)
function decode_from_base64 {
    local INPUT_FILE=""
    local OUTPUT_FILE=""

    echo ""
    echo "--- Option 2: Decode FROM Base64 ---"

    get_paths "decode from Base64" INPUT_FILE OUTPUT_FILE

    echo "Decoding '$INPUT_FILE' from Base64, saving as '$OUTPUT_FILE'..."

    # Perform the Base64 decoding - FIXED: Using shell redirection (>) instead of -o
    if base64 -d "$INPUT_FILE" > "$OUTPUT_FILE"; then
        echo ""
        echo "✅ SUCCESS: File content successfully decoded back to original format."
        echo "Output saved to: $OUTPUT_FILE"
    else
        error_exit "Decoding failed. Check that the input file is valid Base64 content."
    fi
}

# Main script logic
while true; do
    echo ""
    echo "=========================================="
    echo "     File Encoding Utility (Base64)       "
    echo "=========================================="
    echo "1) Encode file TO Base64 (Obfuscates text)"
    echo "2) Decode file FROM Base64 (Reverts text)"
    echo "3) Exit"
    echo "------------------------------------------"

    read -p "Enter your choice (1, 2, or 3): " choice

    case $choice in
        1)
            encode_to_base64
            ;;
        2)
            decode_from_base64
            ;;
        3)
            echo "Exiting script. Goodbye!"
            break
            ;;
        *)
            echo "Invalid choice. Please enter 1, 2, or 3."
            ;;
    esac

    # Pause before showing the menu again
    if [ "$choice" != "3" ]; then
        echo ""
        read -n 1 -s -r -p "Press any key to continue..."
    fi

done
