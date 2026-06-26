<App>
  <Include src="./functions.rsx" />
  <CustomAppTheme
    id="$appTheme"
    _migrated={true}
    automatic={[
      "#fde68a",
      "#eecff3",
      "#a7f3d0",
      "#bfdbfe",
      "#c7d2fe",
      "#fecaca",
      "#fcd6bb",
    ]}
    borderRadius="4px"
    canvas="#fbf9f9"
    danger="#dc2626"
    defaultFont={{ size: "12px", name: "montserrat" }}
    h1Font={{ size: "36px" }}
    h2Font={{ size: "28px" }}
    h3Font={{ size: "24px" }}
    h4Font={{ size: "18px" }}
    h5Font={{ size: "16px" }}
    h6Font={{ size: "14px" }}
    highlight="#fde68a"
    info="#3170f9"
    primary="#cc0000"
    secondary=""
    success="#059669"
    surfacePrimary="#ffffff"
    surfacePrimaryBorder=""
    surfaceSecondary="#ffffff"
    surfaceSecondaryBorder=""
    tertiary=""
    textDark="#272937"
    textLight="#ffffff"
    warning="#cd6f00"
  />
  <AppStyles id="$appStyles" css={include("./lib/$appStyles.css", "string")} />
  <Frame
    id="$main"
    _disclosedFields={{ array: [] }}
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    paddingType="normal"
    sticky={false}
    style={{ ordered: [{ canvas: "rgb(251, 249, 249)" }] }}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Breadcrumbs
      id="breadcrumbs1"
      itemMode="static"
      marginType="normal"
      value="{{ retoolContext.appUuid }}"
    >
      <Option
        id="c9776"
        appTarget="5e31d040-f0f1-11ee-9b9a-df41a952f1de"
        itemType="custom"
        label="Products"
      >
        <Event
          id="9ba9841f"
          event="click"
          method="openApp"
          params={{
            ordered: [
              { uuid: "5e31d040-f0f1-11ee-9b9a-df41a952f1de" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                      ],
                    },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Option>
      <Option
        id="b1007"
        itemType="custom"
        label="{{get_manufacture_by_id.data.Name[0]}}"
      />
    </Breadcrumbs>
    <Spacer id="spacer1" marginType="normal" />
    <TextInput
      id="menuSearch"
      formDataKey="{{self.id}}"
      iconBefore="bold/interface-search"
      label=""
      placeholder="Search"
    />
    <Text
      id="text1"
      marginType="normal"
      value="## NEW and QUESTIONABLE Orders"
      verticalAlign="center"
    />
    <Spacer id="spacer2" marginType="normal" />
    <Table
      id="table1"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ New_Q_Orders.data }}"
      defaultFilters={{
        0: {
          ordered: [
            { id: "fd068" },
            { columnId: "b737a" },
            { operator: "doesNotInclude" },
            { value: "am" },
            { disabled: false },
          ],
        },
      }}
      defaultSelectedRow={{ mode: "none", indexType: "display", index: 0 }}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      margin="0"
      overflowType="pagination"
      persistRowSelection={true}
      rowHeight="small"
      searchTerm="{{menuSearch.value}}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      style={{}}
      templatePageSize="15"
    >
      <Column
        id="2b3cf"
        alignment="left"
        editable={false}
        editableOptions={{ showStepper: true }}
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="sum"
        key="OrderID"
        label="Order ID"
        placeholder="Enter value"
        position="left"
        size={108.21875}
      >
        <Event
          id="d9a20e7a"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'var orderID = table1.selectedRow.OrderID;\n\nvar isUAT = urlparams.href.startsWith("https://admin-uat.pyrworkshop.com");\n\nvar baseURL = isUAT\n    ? "https://uatpyr-db01.pyrworkshop.com/cgi-bin/show_orders.pl?search_type=order_id&search_value="\n    : "https://pyr-db01.pyramydair.com/cgi-bin/show_orders.pl?search_type=order_id&search_value=";\n\nvar fullURL = baseURL + orderID + "&search=1";\n\nutils.openUrl(fullURL, { newTab: true });\n/*var baseURL = "https://uatpyr-db01.pyrworkshop.com/cgi-bin/show_orders.pl?search_type=order_id&search_value=";\n\nvar fullURL = baseURL + table1.selectedRow.OrderID + "&search=1";\n\nutils.openUrl(fullURL, { newTab: true});*/',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="f8e9e"
        alignment="left"
        backgroundColor="rgba(0, 0, 0, 0)"
        editable="false"
        format="avatar"
        formatOptions={{
          icon: '{{ item === "success" ? "/icon:bold/interface-validation-check-circle" : "/icon:bold/interface-alert-warning-circle" }}',
          widthType: "fit",
          image:
            "{{ currentSourceRow.BrandCode == 0 \n  ? /*\"https://www.bing.com/images/blob?bcid=rJc308zxQfQH8Ml.nDq.YZQpIuEj.....9Q\"*/ 'https://www.pyramydair.com/favicon.ico'\n  : currentSourceRow.BrandCode == 1 \n  ? 'https://www.bing.com/images/blob?bcid=rJc308zxQfQH8Ml.nDq.YZQpIuEj.....9Q' /*'https://www.airventuri.com/av/favicon.ico'*/\n  : currentSourceRow.BrandCode == 2 \n  ? 'https://www.airgundepot.com/favicon.ico'\n  : null}}",
        }}
        groupAggregationMode="sum"
        key="BrandCode"
        label="Brand"
        placeholder="No user"
        position="center"
        size={88.453125}
        summaryAggregationMode="none"
        valueOverride={
          '{{item == 0 ? "PYR" : (item == 1 ? "AV" : (item == 2 ? "AGD" : ""))}}'
        }
      />
      <Column
        id="c1d73"
        alignment="left"
        editableOptions={{ showStepper: true }}
        format="string"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="Salesperson"
        label="Sales Associate"
        placeholder="Enter value"
        position="center"
        referenceId="salesAssociate"
        size={118.015625}
      />
      <Column
        id="f18f9"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="Status"
        label="Status"
        placeholder="Select option"
        position="center"
        size={128.1875}
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="abaf0"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        key="UpdateDt"
        label="Update Date"
        placeholder="Enter value"
        position="center"
        size={155.75}
      />
      <Column
        id="b737a"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="SalesChannelName"
        label="Sales Channel"
        optionList={{
          mode: "manual",
          mappedData: "",
          valueByIndex: "{{ item.OrderID }}",
          labelByIndex: "{{ item.SalesChannelName }}",
          manualData: [
            {
              ordered: [{ value: "Website" }, { color: "{{ theme.success }}" }],
            },
            {
              ordered: [
                { value: "Call Center" },
                { color: "{{ theme.info }}" },
              ],
            },
            {
              ordered: [
                { value: "Wholesale" },
                { color: "{{ theme.highlight }}" },
              ],
            },
          ],
        }}
        placeholder="Select option"
        position="center"
        size={122.984375}
        summaryAggregationMode="none"
      />
      <Column
        id="101b1"
        alignment="left"
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        key="Comment"
        label="Comment"
        placeholder="Enter value"
        position="center"
        referenceId="comment"
        size={69.578125}
        summaryAggregationMode="none"
      />
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      >
        <Event
          id="628cb618"
          event="clickToolbar"
          method="trigger"
          params={{ ordered: [] }}
          pluginId="New_Q_Orders"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <ToolbarButton
        id="3c"
        icon="bold/interface-download-button-2"
        label="Download"
        type="custom"
      >
        <Event
          id="951ebbad"
          event="clickToolbar"
          method="exportData"
          params={{
            ordered: [{ options: { ordered: [{ fileType: "csv" }] } }],
          }}
          pluginId="table1"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <ToolbarButton
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="0fc29ab5"
          event="clickToolbar"
          method="refresh"
          pluginId="table1"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <Event
        id="9b6c5ac6"
        event="changePage"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (temp.value && Array.isArray(temp.value)) {\n    const filteredData = temp.value.filter(row => {\n        // Add your filtering condition here\n        // Example: Filter out rows where SalesChannel includes "Amazon" and FN or LN is null\n        return !(\n            (row.SalesChannelName && row.SalesChannelName.toLowerCase().includes("amazon")) &&\n            (!row.FN || !row.LN)\n        );\n    });\n\n    // Update table data\n    table1.setData(filteredData);\n} else {\n    table1.setData([]); \n}\ntable1.',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Table>
    <Include src="./src/collapsibleContainer1.rsx" />
  </Frame>
</App>
