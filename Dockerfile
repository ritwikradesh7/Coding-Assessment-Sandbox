#using python:3.10-slim as base image
FROM python:3.10-slim

# Create a user to avoid running as root within the docker container (for security)
RUN useradd -ms /bin/bash grader

# Set working directory for grader
WORKDIR /home/grader

# Copy all necessary files into container
COPY run_code.sh grading.py input.txt expected_output.txt user_code.py ./

# Ensure run_code.sh is executable
RUN chmod +x run_code.sh

#Switching to non-root user after doing necessary checks as root
USER grader

# The command to run when container starts
ENTRYPOINT ["./run_code.sh"]
