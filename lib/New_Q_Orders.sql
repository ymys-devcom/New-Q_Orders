SELECT
o.`OrderID`
,o.`BrandCode`
,os.`Status`
,os.`UpdateDt`
,sc.`SalesChannelName`
,CONCAT (u.`FN` ,' ',u.`LN`) AS Salesperson
,os.`Comment`
FROM Orders o
JOIN OrderStatus os
ON os.`OrderID` = o.`OrderID`
LEFT JOIN Users u
ON u.`UserID` = o.`SalesPersonID`
JOIN SalesChannels sc
ON sc.`SalesChannelID` = o.`SalesChannelID`
WHERE
 o.`DealerID` IS NULL
AND os.`Status` = 'Questionable' OR (os.`Status` = 'NEW' AND os.`UpdateDt` <= DATE_SUB(NOW(), INTERVAL 30 MINUTE))
ORDER BY
    os.`UpdateDt` ASC;