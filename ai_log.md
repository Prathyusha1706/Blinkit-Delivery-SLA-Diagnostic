# &#x20;          **AI-Assisted Drafting and Validation Log**

##### **Prompt Used**



###### &#x20;        **Task**

&#x20;              Draft a one-page operational report summarizing verified delivery SLA findings from a Blinkit delivery compliance analysis.



###### &#x20;        **Context**

&#x20;              The report is intended for the Regional Operations Director. The analysis covers delivery performance from 2026-10-05 to 2026-11-01.



&#x20;           **Verified findings:**

&#x20;               Overall compliance = 79.01%

&#x20;               First 7 days compliance = 80.97%

&#x20;               Last 7 days compliance = 76.14%

&#x20;               Whitefield - Lunch = 42.63%

&#x20;               Andheri - Evening = 48.49%

&#x20;               Koramangala - Evening = 59.54%

&#x20;               Fruits \& Vegetables category = 62.40%

&#x20;               Target compliance = 80%

&#x20;          

###### &#x20;         **Constraints**

&#x20;                Do not recalculate any numbers.

&#x20;                Use only the values provided.

&#x20;                Do not invent causes.

&#x20;                If the data does not show a cause, write "cause unknown".

&#x20;                Keep the report under 350 words.

&#x20;                Recommendations must be operationally actionable.

&#x20;                Use clear business language suitable for a weekly operations review.

###### &#x20;         **Format**

&#x20;               **Include:**

&#x20;                     Headline

&#x20;                     Audience and Timeline

&#x20;                     Data Source and Period

&#x20;                     Decision Required

&#x20;                     What We Found

&#x20;                     Evidence

&#x20;                     Recommendation

&#x20;                     Next Steps

&#x20;                     Limitations

##### **Issues Found in the First AI Draft and Fixes Applied**

###### &#x20;     **Issue 1: Invented Cause**

&#x20;            **Problem:**

&#x20;              The first draft stated that Whitefield Lunch performance was caused by rider shortages.



&#x20;            **Why it was incorrect:**



&#x20;               The dataset contains delivery outcomes only and does not include rider availability data.  

&#x20;            **Prompt Change:**



&#x20;               "Do not infer operational causes. If the data does not identify a cause, explicitly write 'cause unknown'."



&#x20;            **Result:**



&#x20;               The revised draft removed the unsupported explanation and stated that the cause is unknown.



###### &#x20;     **Issue 2: Vague Comparison**

&#x20;            

&#x20;            **Problem:**



&#x20;              The first draft said that compliance was "significantly lower" without identifying the comparison benchmark.



&#x20;            **Why it was incorrect:**



&#x20;              The statement did not specify whether the comparison was against the KPI target or another segment.



&#x20;            **Prompt Change:**



&#x20;              "Every comparison must identify its benchmark and include the supporting value."



&#x20;            **Result:**



&#x20;              The revised draft stated that overall compliance of 79.01% was below the target of 80%

&#x20;        

###### &#x20;     **Issue 3: Unsupported Recommendation**

&#x20;   

&#x20;             **Problem:**



&#x20;               The first draft recommended hiring additional riders immediately.



&#x20;             **Why it was incorrect:**



&#x20;               The analysis identifies performance issues but does not prove staffing shortages.



&#x20;             **Prompt Change:**



&#x20;               "Recommendations must be tied to observed results and avoid assumptions about root causes."



&#x20;             **Result:**



&#x20;               The revised recommendation focused on reviewing operational capacity and staffing allocation rather than assuming a specific cause.

&#x20;   

&#x20;          



##### **Validation Note**

&#x20;    

###### &#x20;             **Title**    

&#x20;                

&#x20;                   Blinkit Delivery SLA Diagnostic Validation

&#x20;             

###### &#x20;             **Sources**

&#x20;              

&#x20;                 blinkit\_sla.db

&#x20;                 cluster\_band\_cells.csv

&#x20;                 daily\_compliance.csv

&#x20;                 category\_compliance.csv

&#x20;                 kpi\_summary.csv

&#x20;                 focus\_delivery\_minutes.csv

&#x20;                 Blinkit\_SLA\_Analysis.xlsx'

###### &#x20;           **AI Usage**

&#x20;                  AI was used to improve report wording and structure after all numerical results had been independently verified.

###### &#x20;           **Manual Checks Performed**

&#x20;                  Verified KPI values against SQL outputs.

&#x20;                  Verified bottleneck cells against cluster\_band\_cells.csv.

&#x20;                  Verified trend values against kpi\_summary.csv.

&#x20;                  Verified category rankings against category\_compliance.csv.

&#x20;                  Verified spreadsheet statistics against Blinkit\_SLA\_Analysis.xlsx.  

###### &#x20;           **Changes Made**

&#x20;                  

&#x20;                  Removed unsupported causal statements.

&#x20;                  Added benchmark values to all comparisons.

&#x20;                  Replaced vague recommendations with evidence-based actions.

&#x20;                  Reduced report length to remain within the required limit.

&#x20;               

###### &#x20;           **Analysis Limits**

&#x20;                 

&#x20;                   **T**he dataset measures delivery outcomes but does not contain information on traffic conditions, rider availability, staffing levels,               inventory constraints or weather. Therefore, operational causes cannot be determined and remain unknown.

&#x20;                         

&#x20;                    

&#x20;              

&#x20;              

&#x20;                  

&#x20;               





&#x20;             

&#x20;            

&#x20;             

&#x20;             

&#x20;                      

&#x20;                  







