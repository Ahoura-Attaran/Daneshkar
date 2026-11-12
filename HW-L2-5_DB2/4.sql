USE SupportAhoura;

WITH KARMOZD AS (
SELECT *,
       CASE -- مبالغ به ریال در نظر گرفته شدند برای همین یک صفر اضافه دارند اگه 25000 میزاشتیم عملا شرط وسط خیلی کم کاربرد میشد
            WHEN TRANTYPE = '00' AND AMOUNT > 250000 THEN 2600 -- اینجا چون سوال گفته بود بالای 25000 هزار پس در نظر گرفتم که خود مبلغ توی شرط قبلیه
            WHEN TRANTYPE = '00' AND AMOUNT <= 250000 AND AMOUNT >= 50000 THEN AMOUNT * 0.01 -- در هر صورت میتونستیم بزرگتر مساوی رو برای شرط  بالا بزاریم این مورد دقیقا در سوال مشخص نشده بود
            WHEN TRANTYPE = '00' AND AMOUNT < 50000 THEN 250 -- برای همین من بازه کارمزد 1 درصد رو بسته و از خود 5000 تا 25000 درنظر گرفتم امیدوارم که اشتباه نکرده باشم
            WHEN TRANTYPE = '31' THEN 2000
            WHEN TRANTYPE = '50' THEN 1000
        END AS mablagh_karmozd
    FROM TB_TRANSACTIONS
        WHERE TRANSTATUS = 'S') -- شرط موفق بودن رو برای محاسبه درست کارمزد گذاشتم
SELECT  TERMINALNO, SUM(mablagh_karmozd) AS TOTAL, SUBSTRING(TRANDATE,1,6) AS MONTH -- ساب استرینگ تاریخ برای جداسازی بر اساس ماه گذاشته شد میتونستم توی سلکت نذارمش ولی برای مشخص شدن در خروجی گذاشتم بمونه
FROM KARMOZD
GROUP BY  TERMINALNO, SUBSTRING(TRANDATE,1,6)
ORDER BY TERMINALNO, MONTH;