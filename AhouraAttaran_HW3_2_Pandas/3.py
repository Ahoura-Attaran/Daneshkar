import numpy as np
import pandas as pd

data = np.array([
    ("Ahoura", 23, 85.5),
    ("Sara", 28, 58.0),
    ("Reza", 30, 72.3),
    ("Mina", 24, 62.5)
], dtype=[
    ("name", "U20"),
    ("age", "i4"),
    ("weight", "f4")
])

# print(data)

df = pd.DataFrame(data)

# print(df)

result = df[df["age"] > 25]

print(result)
