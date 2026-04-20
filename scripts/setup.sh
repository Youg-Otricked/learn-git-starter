#!/usr/bin/env bash
#i guess you can read this file, good on you being cautious about the internet

# gets the directory of the script
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
# gets the directory below the script (the project root)
TARGET_DIR=$(dirname "$SCRIPT_DIR")
echo "Cleaning git files"
[[ -f "$TARGET_DIR/.gitignore" ]]     && rm -f "$TARGET_DIR/.gitignore" # if there is a .gitignore delete it
[[ -f "$TARGET_DIR/.gitattributes" ]] && rm -f "$TARGET_DIR/.gitattributes" # if there is a .gitattributes delete it
[[ -d "$TARGET_DIR/.git" ]]           && rm -rf "$TARGET_DIR/.git" # if there is a .git dir delete it
[[ -d "$TARGET_DIR/.github" ]]        && rm -rf "$TARGET_DIR/.github" # if there is a .github dir delete it
# deletes this script.
rm -f "$SCRIPT_DIR/setup.sh"
echo "Succesfully cleaned up. Get ready to start the course!"
