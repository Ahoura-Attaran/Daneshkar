import pandas as pd 
import numpy as np 

data = np.random.random((5, 5))
# print(data)

df = pd.DataFrame(data)

mean_value = data.mean()

df = df.mask(df > mean_value, 'High') 
print(df)