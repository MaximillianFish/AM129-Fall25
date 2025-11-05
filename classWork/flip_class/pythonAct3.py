import numpy as np

x = np.array([])


if __name__ == "__main__":
    ans = 0
    n1 = int(input("1st input n1 = "))
    n2 = int(input("2st input n2 = "))
    for i in range(n1,n2+1,1):
        x = np.append(x,i)
    print(x.sum())