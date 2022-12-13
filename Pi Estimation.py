import numpy as np
import math
import matplotlib.pyplot as plt

rad = 5
neg_rad = rad * -1

n = 10**6
multi = 25
n = int(n * multi)

x = np.random.uniform(low=neg_rad, high=rad, size=n)
y = np.random.uniform(low=neg_rad, high=rad, size=n)

tester = x ** 2 + y ** 2 <= rad ** 2
cir_perc = sum(tester) / n

sq_area = (2 * rad) ** 2
cir_area = sq_area * cir_perc

# A = π * r**2
p = cir_area / rad ** 2
delta = abs(math.pi - p)

print(math.pi)
print(p)
print(delta)

# Create a Plot
color_map = 'Blues'
plt.scatter(x, y, c=tester, cmap=color_map)
plt.axis('off')
plt.show()
