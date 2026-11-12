import numpy as np

tens = np.random.randint(0,50, (3,4,5))
print(tens)
tens = np.swapaxes(tens, 0, 2) # اینو از جی پی تی پرسیدم فکر کنم نبود توی ویدیو ها چون یادم نمیاد چیزی 
print(tens)