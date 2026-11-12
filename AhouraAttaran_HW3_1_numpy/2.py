import numpy as np 

np.random.seed(14)

a = np.random.randint(1, 21, 10) # 21 چون خود 20 هم توی انتخاب ها باشه هرچند در خروجی تفاوتی ایجاد نمیکنه 
print(a)
b = np.random.randint(1, 21, 10)
print(b)
equal = np.intersect1d(a, b)
print(equal)


# a = np.random.randint(1, 20, 10) #برای تست تفاوت خروجی 20 با 21 که فرقی نکرد 
# print(a)
# b = np.random.randint(1, 20, 10)
# print(b)
# equal = np.intersect1d(a, b)
# print(equal)