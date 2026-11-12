import numpy as np
import pandas as pd

# df = pd.DataFrame(np.random.rand(3, 10), columns=["A", "B", "C"]) این اررور می خوره چون 3 تا اسم ستون دادین ولی 10 تا ستونداره 
df = pd.DataFrame(np.random.rand(3, 5), columns=["A", "B", "C", "D", "E"]) #من خودم صرفا پنج ستونش کردم 

print(df)

df = df.sample(frac=1).reset_index(drop = True) # از stack over flow  کمک گرفتم 

print(df)