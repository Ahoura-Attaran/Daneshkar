USE SupportAhoura;

WITH avgtran AS( --  cte برای محاسبه میانگین کل تراکنش های موفق بزرگتر از صفر
SELECT AVG(Amount) as avg_amount
FROM TB_TRANSACTIONS
WHERE TRANSTATUS = 'S'
AND AMOUNT > 0
AND AMOUNT IS NOT NULL)
SELECT CITYNAME, count(t.RRN) AS Tedad, avg(T.AMOUNT) AS Miangin -- اینجا میانگین شهر و تعداد تراکنشش هاش حساب میشه
FROM TB_TRANSACTIONS T
INNER JOIN TB_MERCHANTS M ON t.TERMINALNO = M.TERMINAL_NO
WHERE t.TRANSTATUS = 'S' -- شزوط تراکنش موفق و غیر صفر
AND t.AMOUNT IS NOT NULL
AND T.AMOUNT > 0
GROUP BY CITYNAME -- گروه بندی بر اساس شهر
HAVING avg(t.AMOUNT) > (select avg_amount FROM avgtran) -- انتخاب شهر های بزرگتر از میانگین
ORDER BY Miangin -- ترتیب صعودی( در صورت سوال ترتیب از بیشتر به کمتر یا از کمتر به بیشتر ذکر نشده بود)
