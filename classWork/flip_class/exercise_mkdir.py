# To run this file, >>> python exercise_mkdir.py 'foo1' 'foo2'

import sys, os

dir_list=sys.argv[1:]
print(dir_list)

for arg in dir_list:
    print(arg)
    #os.mkdir(str(arg))
    
    if str(arg) in os.listdir(os.curdir):
        cmd = "rm -rf " + str(arg)
        os.system(cmd)
        
    os.mkdir(str(arg))
