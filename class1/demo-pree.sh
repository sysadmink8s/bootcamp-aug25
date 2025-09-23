#!/bin/bash
echo "Starting main process (PID: $$)"

# Function to create a subprocess that gets stuck
create_stuck_subprocess() {
  local name=$1
  echo "Creating subprocess: $name"
  (
    echo "Subprocess $name started (PID: $$)"
    # Simulate getting stuck - infinite loop with occasional output
    while true; do
      echo "Subprocess $name is stuck... waiting"
      sleep 10
    done
  ) &
}

# Create multiple stuck subprocesses
create_stuck_subprocess "worker-1"
create_stuck_subprocess "worker-2"
create_stuck_subprocess "database-conn"

# Main process also gets stuck
echo "Main process entering infinite loop..."
while true; do
  echo "Main process still running..."
  sleep 15
done

