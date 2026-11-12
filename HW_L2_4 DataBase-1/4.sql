USE SupportAhoura;

SELECT TOP (5) *
FROM tb_transactions
WHERE TRANDATE LIKE '140112%'
  AND TERMINALNO IN (
      SELECT TERMINAL_NO
      FROM tb_merchants
      WHERE PROVINCENAME = N'آذربايجان شرقي'
  )
  AND AMOUNT > 0
    AND TRANSTATUS = 'S'
ORDER BY AMOUNT ASC;
