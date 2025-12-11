#!/usr/bin/env python3

import sys, os

# Get directory list from command line: e.g., python script.py foo1 foo2 foo3
dir_list = sys.argv[1:]

# If nothing is passed, default to foo1, foo2, foo3
if not dir_list:
    dir_list = ["foo1", "foo2", "foo3"]

print("Directories to process:", dir_list)

# Remember the original working directory so we can always come back
base_dir = os.getcwd()

for i, arg in enumerate(dir_list, start=1):
    dirname = str(arg)
    print(f"\nProcessing directory: {dirname}")

    # # If directory already exists, remove it first
    # if dirname in os.listdir(os.curdir):
    #     cmd = "rm -rf " + dirname
    #     print(f"  Directory {dirname} exists, removing with: {cmd}")
    #     os.system(cmd)
        
    # If directory already exists, go into it to append
    # if dirname in os.listdir(os.curdir):
    #     os.chdir(dirname)
    #     open(filename, "a")
    #     filename.write("Happy Thanksgiving from the file name foo*.txt")
        
        
    #     # cmd = "rm -rf " + dirname
    #     # print(f"  Directory {dirname} exists, removing with: {cmd}")
    #     # os.system(cmd)

    dirExists = False
    if dirname not in os.listdir(os.curdir):
        # (1) Create foo1, foo2, foo3 directories (or whatever names are passed)
        os.mkdir(dirname)
        print(f"  Created directory: {dirname}")
    else:
        dirExists = True
        

    # (2) Go into each directory
    os.chdir(dirname)

    # Determine the file name: foo1.txt in foo1, foo2.txt in foo2, etc.
    filename = f"foo{i}.txt"

    if dirExists == False:
        # (3) Create foo*.txt and write the message
        with open(filename, "w", encoding="utf-8") as f:
            msg = f"hello, my file name is {filename}\n"
            f.write(msg)

        print(f"  Created file: {filename}")
        print(f"  Wrote: {msg.strip()}")
    else:
        file = open(filename, "a")
        file.write("Happy Thanksgiving from the file name foo*.txt")
        

    # Go one directory up (back to base_dir) before going to the next foo*
    os.chdir(base_dir)
    print(f"  Returned to: {os.getcwd()}")

print("\nDone.")