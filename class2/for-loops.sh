# # 0. Basic for loop structure
# #!/bin/bash
# # for loop basic
# for i in 1 2 3 4 5
# do
# echo $i
# done

# # 1. Simple list iteration
# #!/bin/bash
# # Simple list iteration
# for fruit in apple banana orange grape
# do
#     echo "I like $fruit"
# done

# # 2. Numerical iteration with arithmetic operations
# #!/bin/bash
# # Count from 1 to 10
# for ((i=1; i<=10; i++))
# do
#     echo "Number: $i"
#     # Calculate square
#     square=$((i * i))
#     echo "Square of $i is $square"
# done

# # 3. Copying one file to multiple servers (using a jump host with access a multiple servers passwordless)
# First, configure the jumphost and create a "hosts" file with the IPs of the servers you want to copy the file to.
# #!/bin/bash
# vi hosts
# for i in `cat hosts`
# do
# scp nginx.conf ec2-user@$i:/home/ec2-user
# done   


# # 4. Process all .txt files in a directory and display their line and word counts 
# #!/bin/bash
# for file in *.txt
# do
#     if [ -f "$file" ]; then
#         echo "Processing: $file"
#         lines=$(wc -l < "$file")
#         echo "  Lines: $lines"
#         words=$(wc -w < "$file")
#         echo "  Words: $words"
#         echo "---"
#     fi
# done

# # 5. Analyze running processes and filter based on memory usage
#!/bin/bash
# Process running processes and analyze memory usage
high_memory_processes=()
for pid in $(ps -eo pid --no-headers)
do
    # Get memory usage for each process
    mem=$(ps -p $pid -o rss= 2>/dev/null)
    
    if [ -n "$mem" ] && [ "$mem" -gt 50000 ]; then  # > 50MB
        process_name=$(ps -p $pid -o comm= 2>/dev/null)
        high_memory_processes+=("$process_name:$mem")
        echo "High memory process: $process_name (PID: $pid, Memory: ${mem}KB)"
    fi
done
echo "Found ${#high_memory_processes[@]} high memory processes"

