# &#x20;       Blinkit Delivery SLA Dashboard Specification



###### **Worksheet W1: Daily Trend**



&#x20;            Data Source: daily\_compliance.csv



&#x20;            Chart Type: Line Chart



&#x20;            Columns Shelf: order\_date



&#x20;            Rows Shelf: compliance\_pct



&#x20;            Marks: Line



&#x20;            Labels: Off



&#x20;            Filters: None



&#x20;            Sort: order\_date ascending



&#x20;            Annotations: Point Annotation: "Lowest compliance observed on 2026-10-31 (72.86%)."



&#x20;            Area Annotation: "Last 7 days compliance period."



&#x20;            Displayed Values: First Day (2026-10-05): 76.50% Last Day (2026-11-01): 73.91% Lowest Day (2026-10-31): 72.86%

###### 

###### **Worksheet W2: Cluster-Band Cells**

&#x20;               Data Source: cluster\_band\_cells.csv



&#x20;               Chart Type: Horizontal Bar Chart



&#x20;               Columns Shelf: compliance\_pct

&#x20;               

&#x20;               Rows Shelf: cell\_label



&#x20;               Marks: Bar



&#x20;               Label: Show mark labels



&#x20;               Sort: Ascending by compliance\_pct



&#x20;               Colour: Red:



&#x20;                            Whitefield - Lunch

&#x20;                            Andheri - Evening

&#x20;                            Koramangala - Evening

&#x20;                            Grey: All remaining cells



&#x20;               Displayed Values: Whitefield - Lunch = 42.63% Andheri - Evening = 48.49% Koramangala - Evening = 59.54%



###### **Worksheet W3 Worst N**



&#x20;         Data Source: cluster\_band\_cells.csv



&#x20;         Chart Type: Bar Chart



&#x20;         Parameter: Name: N Type: Integer Current Value: 3 Range: 3 to 7



&#x20;         Filter: Lowest N cells by compliance\_pct



&#x20;         Displayed Values at N = 3:



&#x20;              Whitefield - Lunch = 42.63%

&#x20;              Andheri - Evening = 48.49%

&#x20;              Koramangala - Evening = 59.54%

&#x20;              Displayed Values at N = 5:



&#x20;              Whitefield - Lunch = 42.63%

&#x20;              Andheri - Evening = 48.49%

&#x20;              Koramangala - Evening = 59.54%

&#x20;              Powai - Evening = 74.26%

&#x20;              Whitefield - Evening = 78.03%



###### **Worksheet W4: Category Compliance**

&#x20;          

&#x20;         Data Source: category\_compliance.csv

&#x20;         

&#x20;         Chart Type: Bar Chart



&#x20;         Columns Shelf: compliance\_pct

&#x20;         

&#x20;         Rows Shelf: category



&#x20;         Sort: Ascending



&#x20;         Colour: Red: Fruits \& Vegetables



&#x20;         Grey: All remaining categories



&#x20;         Displayed Values: 

&#x20;                   Fruits \& Vegetables = 62.40% 

&#x20;                   Household = 81.63% 

&#x20;                   Snacks \& Beverages = 83.56% 

&#x20;                   Personal Care = 84.57% 

&#x20;                   Dairy \& Bread = 84.74%    



###### **Worksheet W5 KPI Big Numbers**   



&#x20;        Data Source: kpi\_summary.csv

&#x20;      

&#x20;        Chart Type: Text Marks



&#x20;        Displayed Values: Overall Compliance = 79.01% 

&#x20;                          First 7 Days = 80.97% 

&#x20;                          Last 7 Days = 76.14%

###### 

###### **Dashboard Assembly**

&#x20;        

&#x20;        Dashboard Size: 1200 x 768



&#x20;        Title: Blinkit Delivery SLA Diagnostic Dashboard



&#x20;        Layout Order:

&#x20;            

&#x20;                  1. KPI Summary

&#x20;                  2. Daily Trend

&#x20;                  3. Cluster-Band Cells

&#x20;                  4. Worst N

&#x20;                  5. Category Compliance



&#x20;        City Filter: Displayed on dashboard.

&#x20;       

&#x20;        Filter Reach: W2 only.

&#x20;

&#x20;        The filter does not affect:



&#x20;                W1 Daily Trend

&#x20;                W3 Worst N

&#x20;                W4 Category

&#x20;                W5 KPI Summary

&#x20;        Reason: A city filter applied to W3 could result in fewer than N bars rather than showing that city's lowest N cells.



&#x20;        Action Filter: Clicking a bar in W2 filters W3.

&#x20;        

&#x20;        After Clicking Whitefield - Lunch: W3 shows: Whitefield - Lunch = 42.63%

###### 

###### **Story Points**

&#x20;        

&#x20;        Story Point 1 Caption: "Overall compliance declined from 80.97% to 76.14% over the four-week period." View: W1 Daily Trend

&#x20;        

&#x20;        Story Point 2 Caption: "Whitefield Lunch achieved only 42.63% SLA compliance." View: W2 Cluster-Band Cells



&#x20;        Story Point 3 Caption: "Andheri Evening compliance dropped to 48.49%." View: W2 Cluster-Band Cells



&#x20;        Story Point 4 Caption: "Fruits \& Vegetables recorded the lowest category compliance at 62.40%." View: W4 Category Compliance



&#x20;        Story Point 5 Caption: "Three cluster-band cells account for the major SLA bottlenecks." View: W3 Worst N

&#x20;        



&#x20;    





