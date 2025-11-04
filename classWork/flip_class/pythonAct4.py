import numpy as np

if __name__ == "__main__":
    ans = 0
    n1 = int(input("1st input n1 = "))
    n2 = int(input("2st input n2 = "))
    x = np.arange(n1,n2+1,1)
    y = np.sort(x)[::-1]
    # print(y)
    # print(x)
    # for i in range(len(x)):
    #     ans += (x[i]+y[i])/2
    # print(ans)
    ans = (sum(x)+sum(y))/2
    print(ans)