import numpy as np 

ren = np.arange(0,1000)
# print(ren)
ren = ren.reshape(50, 20)
# print(ren)

# ba farz zoj bodan 0 
se_ren = ren[::2, 1::2]
print(se_ren)