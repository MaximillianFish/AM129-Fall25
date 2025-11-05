import numpy as np

def find_pi(num_samples):

    x = np.random.rand(num_samples)
    y = np.random.rand(num_samples)

    inside_circle = np.sum(x**2 + y**2 <= 1.0)

    return 4.0 * inside_circle / num_samples

if __name__ == "__main__":
    L = [10,100,1000,10000,100000,1000000,10000000] # this is a list that contains different sample sizes
    for n in L:
        pi_est = find_pi(n)
        print(f"Samples: {n:>8} → pi ~ {pi_est:.6f}")


# finding the area of a unit circle by throwing dots at a dart board. The darts that hit inside the unit circle /
# (found via np.sum(x**2 + y**2 <= 1.0)) are counted as boolean TRUE. Everything outside is FALSE. Then we UNSURE WHY WE MULTIPLY BY 4 DIVIDE BY OUTSIDE
# we multiply by 4 becuase we are looking at a quarter circle, then we divide by the area of the square that quarter is set into

# you dont need a certain number of guesses. becuase sometimes a lot will end up inside and a lot will end up outside.
# the more the better but there is no "you need 5 dots or 50 dots" to get an accurate value