USE SupportAhoura;

SELECT TRANDATE,         -- فقط برای اطمینان این دو ستون اضافه شدند وگرنه خواسته سوال همان دو ستون نهایی است
       TERMINALNO,
       MAX(AMOUNT) AS MaxAMOUNT,
       COUNT(*) AS NumberOFTRAN
FROM tb_transactions
-- WHERE TRANSTATUS = 'S'
GROUP BY TRANDATE, TERMINALNO
ORDER BY TRANDATE, TERMINALNO;