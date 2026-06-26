let rawData = New_Q_Orders.data;

if (!rawData || !rawData.OrderID) {
    return []; 
}

let transformedData = rawData.OrderID.map((_, index) => ({
    OrderID: rawData.OrderID[index] || null,
    BrandCode: rawData.BrandCode ? rawData.BrandCode[index] : null,
    Status: rawData.Status ? rawData.Status[index] : null,
    UpdateDt: rawData.UpdateDt ? rawData.UpdateDt[index] : null,
    SalesChannelName: rawData.SalesChannelName ? rawData.SalesChannelName[index] : null,
    Salesperson: rawData.Salesperson ? rawData.Salesperson[index] : null, 
    Comment: rawData.Comment ? rawData.Comment[index] : null,
    FN: rawData.FN ? rawData.FN[index] : null,
    LN: rawData.LN ? rawData.LN[index] : null, 
}));

let filteredData = transformedData.filter(row => {
    if (row.BrandCode == 'Amazon' && (!row.FN || !row.LN)) {
        return false;
    }
    
    if (row.SalesChannelName == 'AMZ' && (!row.FN || !row.LN)) {
        return false;
    }
    /*if (row.Salesperson == null && (!row.FN || !row.LN)) {
        return false;
    }*/
    return true;
});
return filteredData;