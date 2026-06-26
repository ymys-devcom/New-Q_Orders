<GlobalFunctions>
  <SqlQueryUnified
    id="New_Q_Orders"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="new_q_orders_get"
    playgroundQueryUuid="6980e737-8eda-43f7-9f24-d7584c40bf95"
    query={include("./lib/New_Q_Orders.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.52.1"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="3247f8a8"
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: 'let rawData = Filter.data; \n\nif (!rawData || !rawData.OrderID) {\n    return []; \n}\n\nlet transformedData = rawData.OrderID.map((_, index) => ({\n    OrderID: rawData.OrderID[index] || null,\n    BrandCode: rawData.BrandCode ? rawData.BrandCode[index] : null,\n    Status: rawData.Status ? rawData.Status[index] : null,\n    UpdateDt: rawData.UpdateDt ? rawData.UpdateDt[index] : null,\n    SalesChannelName: rawData.SalesChannelName ? rawData.SalesChannelName[index] : null,\n    Salesperson: rawData.Salesperson ? rawData.Salesperson[index] : null, \n    Comment: rawData.Comment ? rawData.Comment[index] : null,\n    FN: rawData.FN ? rawData.FN[index] : null,\n    LN: rawData.LN ? rawData.LN[index] : null, \n}));\n\n\nlet filteredData = transformedData.filter(row => {\n    if (row.SalesChannelName && row.SalesChannelName.toLowerCase().includes("amazon") && (!row.FN || !row.LN)) {\n        return false;\n    }\n    return true;\n});\n\ntemp.setValue(filteredData);\n',
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <JavascriptQuery
    id="Filter"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/Filter.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <State
    id="temp"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
  />
</GlobalFunctions>
