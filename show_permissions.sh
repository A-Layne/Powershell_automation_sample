#!/bin/bash


# we make sure only 1 argument is passed to us as in 1 filename
if [ $# -ne 1 ]; then
  echo "Usage: $0 <filename>"
  exit 1
fi

# assign the argument to a variable
filename="$1"

# we need to check that file exists -f tests for a file and if not we print an error message
if [ ! -f "$filename" ]; then
  echo "Error: File '$filename' does not exist."
  exit 1
fi

# Print file permissions using ls -l the long format of instructions
ls -l "$filename"
