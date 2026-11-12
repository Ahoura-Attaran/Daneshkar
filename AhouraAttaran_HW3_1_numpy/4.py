import numpy as np

np.random.seed(14)

ren = np.random.normal(50,5, 1000)
# print(ren)
print(np.mean(ren))
print(np.median(ren))
print(np.std(ren))