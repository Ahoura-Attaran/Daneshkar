import pandas as pd 

s = pd.Series([40, 30, 20, 10], index=['w', 'x', 'y', 'z'])

print(s.loc['x':'y']) # Az 1 dar nazar greftam 
print(s.iloc[1:3])