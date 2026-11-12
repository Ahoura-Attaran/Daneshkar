import pandas as pd
import numpy as np

l = [
    {'a': 1, 'b': np.nan},
    {'a': 3, 'b': 4},
    {'a': np.nan, 'b': 2}
]

df = pd.DataFrame(l)

# print(df)

df = df.fillna(df.mean())

print(df)