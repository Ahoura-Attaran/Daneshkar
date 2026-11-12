import numpy as np

ren = np.random.randint(0, 50, 10)

three = (ren % 3 == 0)
six = (ren % 6 == 0)

print(ren)
print(ren[three & ~six])