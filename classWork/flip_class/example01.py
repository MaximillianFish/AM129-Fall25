import numpy as np

def find_epsilon():

    # prec = "single"
    prec = "double"

    if prec=="single":
        myprec = np.float32
    
    if prec=="double":
        myprec= np.float64


    eps = myprec(1.0)
    one = myprec(1.0)


    while myprec(1.0) + eps > one:
        eps /= myprec(2.0)
    return eps * myprec(2.0)


if __name__ == "__main__":
    # here, you call the find_eps function
    eps = find_epsilon()
    print("My eps = ", eps)
    
    
    
# What does the code do? What is the math behind it?
    # its finding 'epsilon' by dividing eps+1 by 2 over and over until eps is a value that adds to 1 equals 0.
    # so eps acts as 0 to the computer. Adding it to 1 still counts as 1
