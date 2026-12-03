##### &#x20;                   **Blinkit Delivery SLA Diagnostic**

&#x20;                              **--------------------------------------------------**



###### **## 1. Project Background**



Blinkit's regional operations director has noticed that the share of orders delivered within the 10-minute promise is slipping in Mumbai and Bengaluru.



Currently, she receives one weekly compliance figure averaged across the whole city. This shows that performance is declining, but it does not identify which dark-store clusters or hour bands need attention.



The operations team is adding riders across locations, while the clusters that genuinely need additional resources are not being identified.



###### **## 2. Business Problem**



The current city-wide average does not provide enough detail for the regional operations director to make targeted decisions about rider allocation, staffing, or new-customer promotions.



The goal of this diagnostic is to identify delivery SLA performance by dark-store cluster, hour band, and product category so that the operations team can focus on underperforming areas.



###### **## 3. Project Objective**



Build a weekly delivery SLA diagnostic that helps the regional operations director:



\- Identify clusters and hour bands with low delivery compliance.

\- Compare performance across Mumbai and Bengaluru.

\- Identify product categories associated with lower compliance.

\- Make informed decisions about rider allocation, staffing, and promotions.



###### **## 4. Stakeholder Grid**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**Stakeholder                   |   Interest Level        |              Influence            |        Quadrant         |      Action / Engagement**

**-----------------------------------------------------------------------------------------------------------------------------------------------------------**

**Regional Operations Director  |   Cares a lot           |             Can change,           |       Manage Closely    |    Review KPI results and discuss**

&#x20;                             **|                         |      approve or block the work    |                         |    operational decisions during** 

&#x20;                             **|                         |                                   |                         |    weekly reviews. Owns the official**     

&#x20;                             **|                         |                                   |                         |    business compliance target.**

&#x20;                             **|                         |                                   |                         |**    

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                             **|                         |**           **Can change,             |     Manage Closely      |   Share underperforming cluster and**

**Rider Fleet Lead              |   Cares a lot           |      approve or block the work    |                         |   hour-band results to support rider** 

&#x20;                             **|                         |                                   |                         |   allocation decisions.**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                             **|                         |        Cannot change,             |                         |  Share cluster-level performance and**

**Dark Store Managers           |   Cares a lot           |    approve or block the overall   |      Keep Informed      |  discuss operational improvements.**

&#x20;                             **|                         |           project                 |                         |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                             **|                         |**         **Cannot change,            |                         |  Share category-level compliance**

**Category /                    |   Cares a lot           |    approve or block the overall   |     Keep Informed       |  results to help review promotions**

**Promotions Lead               |                         |            project                |                         |  in low-performing areas.**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                             **|                         |        Cannot change,             |                         |Keep informed only when resource**

&#x20; **Finance Team                |   Cares less            |    approve or block the           |         Monitor         |allocation or staffing decisions have** 

&#x20;                             **|                         |     overall project               |                         |financial implications.**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                             **|                         |    Can change, approve            |                         |Confirm data availability, delivery-**

**Data Engineering/             |   Cares less            |     or block the work             |    Keep Satisfied       |time definitions and the accuracy
BI Team                       |                         |                                   |                         |of the official reporting source**

&#x20;                             **|                         |                                   |                         |Owns the source data and technical**

&#x20;                             **|                         |                                   |                         |definition of delivery-time records.**

**-----------------------------------------------------------------------------------------------------------------------------------------------------------**



###### **Official number owners:**



The Regional Operations Director owns the business compliance target and approves the KPI definition.



The Data Engineering / BI Team owns the source data and delivery-time reporting logic. The diagnostic must use the agreed official delivery-time definition.

###### 

###### **Why these quadrants?**

\- Manage Closely = high interest + high influence.

\- Keep Informed = high interest + low influence.

\- Keep Satisfied = low interest + high influence.

\- Monitor = low interest + low influence.



##### 

##### **## 5. Questions and Playback**

###### 

###### **### 5.1 Rewriting Poor Stakeholder Questions**



###### **\*\*Question 1\*\***



**Original question:** "Do you want a bar chart or a line chart?"



**Improved question:** "How do you currently identify delivery performance issues, and what information would help you understand where the delays are happening?"



Why the original question was poor: It focuses on the visualization format instead of understanding the business problem and the decision the stakeholder needs to make.



###### \*\*Question 2\*\*



**Original question:** "Should it be real-time?"



**Improved question:** "How frequently do you review delivery performance, and how quickly do you need the information to make operational decisions?"



Why the original question was poor: It assumes that real-time information is necessary without understanding the stakeholder's actual decision-making frequency.



###### \*\*Question 3\*\*



**Original question**: "Do you need every late order listed?"



**Improved question**: "What level of detail would help you identify underperforming clusters and decide where additional operational support is required?"



Why the original question was poor: It focuses on listing individual late orders instead of understanding the level of information needed to take action.



###### **### 5.2 Playback**

###### 

Based on the discussion with the regional operations director, the requirements are understood as follows:

###### 

**1. \*\*Initial Request:\*\*** The director initially requested a real-time dashboard showing every late order across all stores.

###### 

**2. \*\*Actual Business Need:\*\*** She needs to identify which dark-store clusters and hour bands are underperforming.

###### 

**3. \*\*Current Challenge:\*\*** Currently, she receives only one weekly city-wide compliance average, which does not identify specific problem areas.

###### 

**4. \*\*Reporting Frequency:\*\*** Weekly reporting is sufficient because she cannot take operational decisions based on daily reports.

###### 

**5. \*\*Proposed Solution:\*\*** Build a weekly delivery SLA diagnostic that measures the percentage of delivered orders completed within 10 minutes.

###### 

**6. \*\*Required Analysis:\*\*** Segment the results by city, dark-store cluster, hour band and product category.

###### 

**7. \*\*Expected Outcome:\*\*** Help the operations team make targeted decisions about rider allocation, staffing and promotions in underperforming areas.





##### **6. Ask → Need → Build**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                                          **|                                                        |**

&#x20;        **Ask (What the director asked)     |           Need (What she actually needs)               |              Build (What we will create)**

&#x20;**-----------------------------------------------------------------------------------------------------------------------------------------------------------                                                                                                  |                                          |                                                        |**

&#x20;  **Show every late order in real time.     |    Identify which clusters have delivery delays.       |    A weekly dashboard showing cluster-wise delivery** 

&#x20;                                          **|                                                        |    performance**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                                          **|                                                        |**

&#x20;  **Show one overall delivery percentage.   |   Compare performance between different cities and     |     SQL queries to calculate delivery compliance**

&#x20;                                          **|   clusters.                                            |     by city and cluster.**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                                          **|                                                        |**

&#x20;  **List all late orders.                   |   Find which product categories have low delivery      |     A report showing category-wise delivery**

&#x20;                                          **|   compliance.                                          |     performance.**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

&#x20;                                          **|                                                        |**

&#x20;  **Provide frequent delivery updates.      |   Get a weekly report to make operational decisions.   |     A weekly SLA report with KPI and trend analysis.**

&#x20;                                          **|                                                        |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**



###### **6.1 Need Statement**

**-----------------------**

&#x20;                     The Regional Operations Director needs to identify clusters and hour bands with low delivery compliance through a weekly report so that she can make better decisions about rider allocation, staffing and promotions.



##### **## 7. KPI Definition**



###### &#x20;**7.1 KPI Name**



**\*\*KPI Name:\*\* 10-Minute Delivery SLA Compliance**



&#x20;                       This KPI measures the percentage of delivered orders that reach customers within the promised 10-minute delivery time.



###### &#x20;**7.2 KPI Definition**

&#x20;

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                  Field                                            |                          Definition                                                  |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Name                                              |          Sub-10-Minute Compliance                                                    |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Definition                                        |          Percentage of delivered orders that are completed within 10 minutes or less.|**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Question Answered                                 |         What percentage of delivered orders met Blinkit's 10-minute delivery promise?|**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Formula                                           |(Number of delivered orders where delivery\_minutes <= 10 ÷ Total delivered orders)×100|**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Counted On                                        |         Delivered orders only                                                        |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Date Used                                         |         order\_date                                                                   |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Cut By                                            |        City, Cluster, Hour Band, Product Category                                    |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Target                                            |        80% compliance                                                                |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Deadline                                          |        End of next quarter                                                           |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Starting Point                                    |        To be completed after Part B Task 3                                           |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Owner                                             |        Regional Operations Director                                                  |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|                 Source                                            |        orders table in blinkit\_sla.db                                                |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**





###### **7.3 Boundary Note**

&#x20;     

&#x20;          The SLA rule defines an order as on-time when: **delivery\_minutes <= 10**



* An order delivered in exactly 10 minutes is counted as compliant.
* This boundary must be documented because changing the definition from <= 10 to < 10 can materially change the reported compliance percentage.
* The final comparison using Part B results will be added after the SQL analysis is completed



##### **8. Decision Log**



**------------------------------------------------------------------------------------------------------------------------------------------------------------**

|    Date           |      Decision                                     |     Agreed By            |             Why It Matters                            |

\------------------------------------------------------------------------------------------------------------------------------------------------------------

|   2026-12-02      | SLA compliance will use delivery\_minutes <= 10    |  Regional Operations     |   Ensures KPI is calculated consistently across all   |       

|                   | as the definition of on-time delivery.            |  Director, Data Team     |   reports                                             |

\------------------------------------------------------------------------------------------------------------------------------------------------------------

|   2026-12-02      | Compliance will be calculated using delivered     |  Regional Operations     |   Prevents cancellations from affecting delivery      |

|                   |  orders only; cancelled orders are excluded.      |  Director, Data Team     |   SLA performance measurement.                        |

\------------------------------------------------------------------------------------------------------------------------------------------------------------

|   2026-12-02      |  Weekly reporting frequency will be used          |  Regional Operations     |   Aligns reporting with the operational review cycle  |

|                   |  instead of real-time monitoring.                 |  Director                |   and decision-making process.                        |

\------------------------------------------------------------------------------------------------------------------------------------------------------------


##### **9. Out of Scope**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

**|              Item                                |                     Reason                                                                            |**

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

|      Real-time monitoring dashboard              | Stakeholder confirmed that weekly reporting is sufficient for operational decisions.                  |

**------------------------------------------------------------------------------------------------------------------------------------------------------------**

|      Listing every individual late order         |The objective is to identify problem clusters and trends rather than investigate individual deliveries.|

\-**-----------------------------------------------------------------------------------------------------------------------------------------------------------**

|     Automated rider allocation recommendations   | The project identifies underperforming areas; staffing decisions remain with operations management.   |

**-------------------------------------------------------------------------------------------------------------------------------------------------------------**    







&#x20;                       

&#x20;   

















