# https://thefiddler.substack.com/p/a-pi-day-puzzle
# https://stackoverflow.com/questions/69185636/how-to-plot-the-equation-for-a-semicircle
# https://stackoverflow.com/questions/39107896/efficiently-finding-the-closest-coordinate-pair-from-a-set-in-python


import numpy as np
# import matplotlib.pyplot as plt
from scipy import spatial
from tqdm import trange

BIG_N = 10**6
SMALL_N = 10**5

rad = 1
neg_rad = rad * -1

def circle(r, h, k, n=10**6):
    x0 = h - r  # determine x start
    x1 = h + r  # determine x finish
    x = np.linspace(x0, x1, n)  # many points to solve for y

    # use numpy for array solving of the circle equation
    y1 = k + np.sqrt(r**2 - (x - h)**2)  
    y2 = - y1
    
    x9 = np.concatenate((x, x))
    y9 = np.concatenate((y1, y2))
    
    return x9, y9


x, y = circle(rad, 0, 0, BIG_N)  
coord_set = list(zip(x, y))
tree = spatial.KDTree(coord_set)

big_x_set = np.random.uniform(low=neg_rad, high=rad, size=BIG_N)
big_y_set = np.random.uniform(low=neg_rad, high=rad, size=BIG_N)
inside_arc = big_x_set** 2 + big_y_set ** 2 <= rad ** 2

x_set = big_x_set[inside_arc][:SMALL_N]
y_set = big_y_set[inside_arc][:SMALL_N]

register = [None] * SMALL_N

# plt.clf()
# plt.scatter(x, y, s=2, c='turquoise') 
# plt.gca().set_aspect("equal", adjustable="box")

for j in trange(SMALL_N, unit_scale=True):
    test_x = x_set[j]
    test_y = y_set[j]

    semi_dist = tree.query([(test_x, test_y)])
    dist = semi_dist[0][0]

    register[j] = dist
    # plt.plot(test_x, test_y, marker=",", linestyle="none")

mn = sum(register) / SMALL_N
print(f"Average Distance to Shore: {mn:.2f}")
# 1/3