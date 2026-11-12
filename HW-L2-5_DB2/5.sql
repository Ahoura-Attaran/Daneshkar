USE SupportAhoura;

SELECT TERMINAL_NO ,
       COUNT(T.RRN)AS NUMBEROFTRAN,
       SUM(CASE
            WHEN TRANTYPE = '00' THEN 1
            ELSE 0
        END) AS PURCHASE ,
       SUM(CASE
           WHEN TRANTYPE = '31' THEN 1
        ELSE 0
       END
       ) AS REAMIN,
       SUM(CASE
           WHEN TRANTYPE = '50' THEN 1
        ELSE 0
       END
       ) AS CHARGE,
       COALESCE(SUM(T.AMOUNT), 0) AS TOTAL --این و چت جی پی تی گفت من همون SUM(AMOUNT) گذاشته بودم
FROM TB_MERCHANTS M
LEFT JOIN TB_TRANSACTIONS T
ON T.TERMINALNO = M.TERMINAL_NO
    AND TRANDATE LIKE '140110%'
--    AND TRANSTATUS = 'S' -- این شرط و وقتی می زاریم کلا ستون ریمین صفر میشه انگار همه موفق نبودن
GROUP BY TERMINAL_NO;