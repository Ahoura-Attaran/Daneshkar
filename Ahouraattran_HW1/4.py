import math
import string 

my_str = input("Please enter ypur sting:\n")

my_str = my_str.replace(string.punctuation, " ")


my_str_list = my_str.split(sep=None)
# print(my_str_list)
my_str_list.sort()
# print(my_str_list)

border = math.floor(len(my_str_list) / 2)

# نیمه اول
first_half = my_str_list[:border]

# نیمه دوم به صورت برعکس
second_half = my_str_list[border:][::-1]

nw = " ".join(first_half + second_half)
    
print(nw)