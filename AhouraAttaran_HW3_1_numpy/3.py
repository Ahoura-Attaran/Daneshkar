import numpy as np

np.random.seed(14)

ren = np.random.uniform(-1, 1, (5,5))
# print(ren)
les_zero = ren < 0
ren[les_zero] = 0

print(ren)