#!/bin/bash

#Adding a timeout of 5 seconds to avoid infinite loops
timeout 5 python3 user_code.py <input.txt > received_output.txt
#Runs the user code, redirecting input from input.txt and saving output to recieved_output.txt

#Running the grader code to compare outputs
python3 grading.py