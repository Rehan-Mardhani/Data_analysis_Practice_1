--------------------------
----- Select Query -------
--------------------------

--- * from everything

USE Practice

Select * from P1_Opportunities_Data -- 4,133

Select new_account_no, opportunity_id from P1_Opportunities_Data

--- Example 1: 1 condition: =
Select * from P1_Opportunities_Data where Product_Category = 'services' -- 1,269

--- Example 2: 1 condition: <> (not)
Select * from P1_Opportunities_Data where Opportunity_Stage <> 'Stage - 0' -- 3,390

--- Example 3: 1 condition: IN ('','',''...)
Select * from P1_Opportunities_Data where Opportunity_Stage IN ('Stage - 0','Stage - 1', 'Stage- 2', 'Stage - 3')  -- 2,076

--- Example 4: 1 condition: NOT IN ('','',''...)
Select * from P1_Opportunities_Data where Opportunity_Stage NOT IN ('Stage - 0','Stage - 1', 'Stage- 2', 'Stage - 3') -- 2,057

--- Example 5: 1 condition: LIKE '%__%'
Select * from P1_Opportunities_Data where New_Opportunity_Name LIKE '%Phase - 1%'

--- Example 6: 2 condition: AND
Select * from P1_Opportunities_Data where Product_Category = 'services' AND Opportunity_Stage = 'Stage - 5'

--- Example 7: 2 condition: OR
Select * from P1_Opportunities_Data where Product_Category = 'services' OR Opportunity_Stage = 'Stage - 5'

--- Example 8: 2 condition: AND /OR
Select * from P1_Opportunities_Data where (Product_Category = 'services' AND Opportunity_Stage = 'Stage - 5') OR New_Opportunity_Name LIKE '%Phase - 7%'

--- Example 9: 1 condition: >
Select * from P1_Opportunities_Data where Est_Opportunity_Value > 50000

--- Example 10: 1 condition: <
Select * from P1_Opportunities_Data where Est_Opportunity_Value < 50000

--- Example 11: 1 condition: BETWEEN
Select * from P1_Opportunities_Data where Est_Opportunity_Value BETWEEN 30000 and 50000


--------------------------------------------
-------WHERE clause with SubQueries---------
--------------------------------------------

SELECT * FROM P1_account_lookup
SELECT * FROM P1_Calendar_lookup
SELECT * FROM P1_Opportunities_Data

-- Example 1 - 1 condition form another table - Banking 
SELECT * FROM P1_Opportunities_Data WHERE New_Account_No IN (SELECT New_Account_No FROM P1_account_lookup WHERE Sector = 'Banking')

-- Example 2 - 1 condition form another table - FY20 
SELECT * FROM P1_Opportunities_Data WHERE Est_Completion_Month_ID IN (SELECT distinct MONTH_ID FROM P1_Calendar_lookup WHERE Fiscal_Year = 'FY20') -- distinc is used to remove duplicates

-- Example 3 - 1 condition form another table - FY20 & 1 condition
SELECT * FROM P1_Opportunities_Data WHERE Est_Completion_Month_ID IN (SELECT distinct MONTH_ID FROM P1_Calendar_lookup WHERE Fiscal_Year = 'FY20') AND Est_Opportunity_Value > 50000

-------------------------------------------------
----------IIF & CASE statements in SQL------------
-------------------------------------------------


SELECT * FROM P1_Opportunities_Data

-- Example 1: 1 IIF conditions - same column names

Select new_account_no, Opportunity_ID, New_Opportunity_Name, Est_Completion_Month_ID, IIF(Product_Category = 'Services', 'Services & Marketing', Product_Category) AS Product_category , Opportunity_Stage, Est_Opportunity_Value from P1_Opportunities_Data

-- Example 2: Multiple IIF conditions with a new column

Select * From
	(Select *,
	IIF(New_opportunity_name Like '%Phase - 1%', 'Phase 1',
	IIF(New_opportunity_name Like '%Phase - 2%', 'Phase 2',
	IIF(New_opportunity_name Like '%Phase - 3%', 'Phase 3',
	IIF(New_opportunity_name Like '%Phase - 4%', 'Phase 4',
	IIF(New_opportunity_name Like '%Phase - 5%', 'Phase 5','Need Mapping'))))) AS Opps_Phase
	From P1_Opportunities_Data) a

where Opps_Phase = 'Need Mapping'


--- Example 1: Case
 
Select New_Account_No, Opportunity_ID, New_Opportunity_Name, Est_Completion_Month_ID,
Case
	When product_category = 'Services' Then 'Services & Marketing'
	Else product_category
	End AS Product_Category,
Opportunity_Stage, Est_Opportunity_Value from P1_Opportunities_Data

-- Example 2: Multiple case with a new column

Select *,
Case
	When New_Opportunity_Name Like '%Phase - 1%' Then 'Phase 1'
	When New_Opportunity_Name Like '%Phase - 2%' Then 'Phase 2'
	When New_Opportunity_Name Like '%Phase - 3%' Then 'Phase 3'
	When New_Opportunity_Name Like '%Phase - 4%' Then 'Phase 4'
	When New_Opportunity_Name Like '%Phase - 5%' Then 'Phase 5' 
	Else 'Need Mapping'
	End AS Opps_Phase
from P1_Opportunities_Data









