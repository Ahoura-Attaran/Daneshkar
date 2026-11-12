USE SupportAhoura;
SELECT DISTINCT *
FROM TB_TRANSACTIONS
WHERE AMOUNT IS NOT NULL
    AND AMOUNT >= 1000000 -- ستون قیمت ریال در نظر گرفته شد
    AND TRANDATE BETWEEN '14011025' AND '14011124'
    AND TRANSTATUS = 'S' --با هماهنگی با منتور این شرط برای درنظر گرفتن فقط تراکنش های موفق به سوالات اضافه شد
ORDER BY TRANDATE
-- اضافه کردن شرط موفقیت نتیجه رو از 2500 تا به 800 تا کاهش میده