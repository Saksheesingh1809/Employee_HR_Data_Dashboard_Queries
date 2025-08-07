
Select *
		From Hr_data;


Select count (employee_number) as employee_Count
			From Hr_data ;

Select count (CF_attrition_count) as Attrition_Count
			From Hr_data 
			Where CF_attrition_count > 0;


SELECT 
    CAST(COUNT(CASE WHEN CF_attrition_count = 1 THEN 1 END) * 100.0 / COUNT(employee_number) AS DECIMAL(10,2)) AS Attrition_Percentage
          FROM Hr_data;

Select count( Case when CF_current_employee = 1 then 1 End ) as Active_Employee
       From Hr_data ;

------------------OR ---------------------

Select Count(CF_Current_Employee)  as Active_Employee
			From Hr_data 
			Where CF_current_Employee = 1 ;


Select cast ( AVG(cast (age as float )) as Decimal(10,2)) as Average_Age
		From Hr_data ;


-------------#-----------------Analsyis by Chart Types


Select Gender , Count(Employee_Count) as Gender_Count
		From Hr_data 
		Group by Gender ;


Select Gender , Count(Employee_Count) as Gender_Count
		From Hr_data 
		Group by Gender ;

Select Marital_Status , Count(employee_count) as Marital_ , Count(case when CF_Attrition_Count = 1 then 1 End ) as Attrition_by_Marital_Status
		From Hr_data 
		Group by Marital_Status ;


-----------------------------------------Job Role Attrition Count ----------------------

Select Job_Role , Count( 
                        Case When CF_Attrition_Count = 1 Then 1 End ) as Job_Role_Attrition
		From Hr_data 
		 Group by Job_role 
		 Order  by  Job_Role_Attrition Asc ;



Select Job_Role , cast (Avg( cast (Years_at_company as float ) ) as decimal(10,2)) as Avg_Years_spent
			From Hr_data 
			Group by Job_role 
			Order by  Avg_Years_spent ;


---------------------Promotional Avenues-----------------


Select years_last_promotion, 
              Sum( Case when department = 'HR' and  CF_attrition_count = 1 then 1 Else 0 End ) as HR ,
			   Sum( Case when department = 'R&D' and  CF_attrition_count = 1 then 1 Else 0 End ) as [R&D] ,
			    Sum( Case when department = 'Sales' and  CF_attrition_count = 1 then 1 Else 0 End ) as Sales,
				Sum( Case when  CF_attrition_count = 1 then 1 Else 0 End ) as Grand_Total
				   From Hr_data 
				   Group by years_last_promotion
				   Order by years_last_promotion ;



SELECT
  Job_Role,
  SUM(CASE WHEN Age < 25                 THEN 1 ELSE 0 END) AS [Under 25],
  SUM(CASE WHEN Age BETWEEN 25 AND 34    THEN 1 ELSE 0 END) AS [25–34],
  SUM(CASE WHEN Age BETWEEN 35 AND 44    THEN 1 ELSE 0 END) AS [35–44],
  SUM(CASE WHEN Age BETWEEN 45 AND 54    THEN 1 ELSE 0 END) AS [45–54],
  SUM(CASE WHEN Age >= 55                THEN 1 ELSE 0 END) AS [55+]
							FROM Hr_data
							GROUP BY Job_Role
							ORDER BY Job_Role;


----------------------Job Satisfaction ------------

Select * 
    From Hr_data ;

Select job_role, 
          Sum ( Case When Job_Satisfaction = 1 then 1 Else 0 End ) as [1],
		        Sum ( Case When Job_Satisfaction = 2 then 2 Else 0 End ) as [2],
				      Sum ( Case When Job_Satisfaction = 3 then 3 Else 0 End ) as  [3] ,
					        Sum ( Case When Job_Satisfaction = 4 then 4 Else 0 End ) as [4] ,
							Count(*)   as Grand_Total 
         From Hr_data
		 Group by Job_Role 
		 Order by  Grand_Total Desc ;

		
----------------OR---------------

Select job_role, 
          Sum ( Case When Job_Satisfaction = 1 then 1 Else 0 End ) as [1],
		        Sum ( Case When Job_Satisfaction = 2 then 2 Else 0 End ) as [2],
				      Sum ( Case When Job_Satisfaction = 3 then 3 Else 0 End ) as  [3] ,
					        Sum ( Case When Job_Satisfaction = 4 then 4 Else 0 End ) as [4] 
         From Hr_data
		 Group by Job_Role 
		 Order by [1] Desc, [2] Desc, [3] Desc , [4] Desc;


-------------------Age Wise Attrition Count ---------------

Select Department , 
          Sum( case When Age < 25 and CF_attrition_Count = 1 then 1 Else 0 End ) as [Under 25],
		  Sum( case When Age between  25 and 34 and CF_attrition_Count = 1 then 1 Else 0 End ) as [25-34],
		  Sum( case When Age between 35 and 44 and CF_attrition_Count = 1 then 1 Else 0 End ) as [35-44],
		  Sum( case When Age between 45 and 54  and CF_attrition_Count = 1 then 1 Else 0 End ) as [45-54],
		  Sum( case When Age > 55   and CF_attrition_Count = 1 then 1 Else 0 End ) as [55+],
	Sum( case When CF_attrition_Count = 1 then 1 Else 0 End ) as Grand_Total 
			From Hr_data
		 Group by Department 
		 Order by Grand_Total ;


Select Education_Field , 
          Sum( case When Age < 25 and CF_attrition_Count = 1 then 1 Else 0 End ) as [Under 25],
				Sum( case When Age between  25 and 34 and CF_attrition_Count = 1 then 1 Else 0 End ) as [25-34],
							Sum( case When Age between 35 and 44 and CF_attrition_Count = 1 then 1 Else 0 End ) as [35-44],
					Sum( case When Age between 45 and 54  and CF_attrition_Count = 1 then 1 Else 0 End ) as [45-54],
		  Sum( case When Age > 55   and CF_attrition_Count = 1 then 1 Else 0 End ) as [55+],
					Sum( case When CF_attrition_Count = 1 then 1 Else 0 End ) as Grand_Total 
			From Hr_data
		 Group by Education_Field
		 Order by Grand_Total ;


-----------------------------Advance Level Analysis--------------------

-------------Attrition Rate by Department & Education--------------------------------------------------


Select *
		From Hr_data ;


Select Education_Field ,
             Sum( Case when Department = 'HR' and CF_attrition_count =1 then 1 Else 0 End ) as [Hr_Department],
			  Sum( Case when Department = 'R&D' and CF_attrition_count =1 then 1 Else 0 End ) as [R&D_Department],
			      Sum( Case when Department = 'Sales' and CF_attrition_count =1 then 1 Else 0 End ) as [Sales_Department],
				  Sum( Case when CF_attrition_count =1 then 1 Else 0 End ) as Grand_Totals
				  From Hr_data 
				  Group by Education_Field ;


Select Education ,
             Sum( Case when Department = 'HR' and CF_attrition_count =1 then 1 Else 0 End ) as [Hr_Department],
			  Sum( Case when Department = 'R&D' and CF_attrition_count =1 then 1 Else 0 End ) as [R&D_Department],
			      Sum( Case when Department = 'Sales' and CF_attrition_count =1 then 1 Else 0 End ) as [Sales_Department],
				  Sum( Case when CF_attrition_count =1 then 1 Else 0 End ) as Grand_Totals
				  From Hr_data 
				  Group by Education ;


-----------------------Attrition Rate by Department and Education ----------------------------

Select Department , Education ,
			Count(*) as Totals ,
			 Sum( Case When CF_Attrition_Count = 1 then 1 Else 0 End ) as  Attrition_Count ,
			 Cast ( Sum ( Case When CF_Attrition_Count = 1 then 1 Else 0 End ) * 100 / Count(*) as Decimal(5,2)) as Attrition_Percentage
                         From Hr_data 
						 Group By Department , Education
						 Order By Department , Education ;



----------------------------Compensation Profile by Job Level-----------------------

Select *
     From Hr_data ;


 Select Job_level, Avg(Monthly_income) as Avg_Monthly_income , 
								Cast ( Avg(cast(stock_option_level as float) ) as Decimal(10,2)) as Avg_stock_option ,
	                    cast( Avg( cast (percent_salary_hike as float) ) as decimal(10,2)) as Avg_hike 
					From Hr_data 
					Group by Job_Level 
					Order by Avg_Monthly_income;


-----------------------------Promotion Lag & Attrition Risk-----------------------

 Select *
       From Hr_data ;

Select Department  , Years_Last_Promotion ,
          Count(*)  as Stagnant_Employees ,
		  Sum( Case When CF_Attrition_Count = 1 Then 1 Else 0 End ) as Attrition_Count ,
		 Cast ( Sum( Case When CF_Attrition_Count = 1 Then 1 Else 0 End ) * 100 / Count(*)  as Decimal(10,2) ) as Attrition_Percent 
		     From Hr_data 
			 Where Years_Last_Promotion > 5
			 Group By Department , Years_Last_Promotion 
			 Order by Attrition_Percent Desc;

---------------------OR--------------------------------

Select Department  , 
          Count(*)  as Stagnant_Employees ,
		  Sum( Case When CF_Attrition_Count = 1 Then 1 Else 0 End ) as Attrition_Count ,
		 Cast ( Sum( Case When CF_Attrition_Count = 1 Then 1 Else 0 End ) * 100 / Count(*)  as Decimal(10,2) ) as Attrition_Percent 
		     From Hr_data 
			 Where Years_Last_Promotion > 5
			 Group By Department 
			 Order by Attrition_Percent Desc;


-------------------------------Environment & Work‑Life Balance Analysis----------------------

Select Environment_Satisfaction ,
          Sum( Case When work_life_balance = 1 then 1 Else 0 End) as WB1 ,
		  Sum( Case When work_life_balance = 2 then 1 Else 0 End) as WB2 ,
		  Sum( Case When work_life_balance = 3 then 1 Else 0 End) as WB3 ,
		  Sum( Case When work_life_balance = 4 then 1 Else 0 End) as WB4 
		     From Hr_data 
			 Group By Environment_Satisfaction 
			 Order By Environment_Satisfaction ;


-------------------------------Department × PerformanceRating Heatmap--------------

Select Department , 
           Sum( Case When Performance_rating = 1 then 1 Else 0 End ) as PR1 ,
		   Sum( Case When Performance_rating = 2 then 1 Else 0 End ) as PR2 ,
		   Sum( Case When Performance_rating = 3 then 1 Else 0 End ) as PR3 ,
		   Sum( Case When Performance_rating = 4 then 1 Else 0 End ) as PR4
					From Hr_data 
					Group by Department 
					Order By Department ;


					Select Department , Performance_Rating
					   From Hr_data 
					   Where Performance_Rating > 0 ;

					SELECT Department, Performance_Rating        # ---------Debug Code 
					FROM Hr_data
					WHERE ROUND(Performance_Rating, 0) = 1;


			SELECT Performance_Rating, COUNT(*) AS Count   #  ------------Debugging Code 
			FROM Hr_data
			GROUP BY Performance_Rating
			ORDER BY Performance_Rating;


------------------------------------Distance_From_Home Buckets----------------------------


Select Distance_from_home 
     From Hr_data ;

Select Bucket , 
			Count(*) as Total , 
			Sum( Case When Cf_Attrition_count = 1 then 1 Else 0 End ) As Attrition ,
			   Cast ( Sum ( Case When Cf_Attrition_count = 1 then 1 Else 0 End ) * 100 / Count(*) as Decimal(5,2) ) as Attrition_Percent
			   From (
			      Select 
				      Case 
					  When Distance_from_home <= 5 Then '0-5 Km' 
					  When Distance_from_home <= 10 Then '6-10 Km'
					   Else '10+ Km'
					   End As Bucket , 
					       CF_Attrition_Count 
						      From Hr_data ) as t 
							  Group by Bucket 
							  Order By Bucket ;


--------------------- OR------------------------------------------

SELECT
  CASE 
    WHEN Distance_From_Home <= 5  THEN '0-5 km'
    WHEN Distance_From_Home <= 10 THEN '6-10 km'
    ELSE '10+ km'
  END AS Bucket,
		  COUNT(*) AS Total,
		  SUM(CASE WHEN CF_attrition_count = 1 THEN 1 ELSE 0 END) AS Attritions,
		  CAST(
			SUM(CASE WHEN CF_attrition_count = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
			AS DECIMAL(5,2)
		  ) AS AttritionPct
FROM Hr_data
GROUP BY
  CASE 
    WHEN Distance_From_Home <= 5  THEN '0-5 km'
    WHEN Distance_From_Home <= 10 THEN '6-10 km'
    ELSE '10+ km'
  END
ORDER BY Bucket;


-------------------------------Longevity vs. Satisfaction Scatter Prep-----------

			SELECT 
			  Total_Working_Years,
			  Job_Satisfaction
			FROM Hr_data
			WHERE Total_Working_Years IS NOT NULL
			  AND Job_Satisfaction IS NOT NULL;


---------------------------Cohort Analysis----------------------------

Select years_at_company  as Cohort_Year ,
    Count(*) as Total_Employee ,
	Sum( Case When CF_Attrition_Count = 1 Then 1 Else 0 End) as Attrition_Count ,
	Sum( Case When CF_Attrition_Count = 1 Then 1 Else 0 End) * 100 / Count(*) as Attrition_Percent 
	  From Hr_data
	  Group bY years_at_company
	   Order By Cohort_Year ;


-------------------------Stagnation Analysis — Long Time, No Promotion------------------


SELECT 
  Department,
  COUNT(*) AS Stagnant_Employees,
  SUM(CASE WHEN CF_Attrition_Count = 1 THEN 1 ELSE 0 END) AS Attritions,
  CAST(
    SUM(CASE WHEN CF_Attrition_Count = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(5,2)
  ) AS Attrition_Percentage
FROM Hr_data
WHERE Years_Last_Promotion >= 5
GROUP BY Department
ORDER BY Attrition_Percentage DESC;



--------------------------------Seniority Impact — Total_Working_Years Buckets

Select 
       CASE 
	        When Total_Working_years< 5 Then '0-4 Years'
			When Total_Working_years < 10  Then '5-10 Years'
		    When Total_Working_years<  15  Then '11-15 Years'
			Else '15+ Years'
			 END     as Experience_Bucket ,
     Count(employee_count) as Total_Hours ,
	 Sum( Case When CF_Attrition_Count = 1 Then 1 Else 0 End) as Attrition ,
	     Cast ( Sum ( Case When CF_Attrition_Count = 1 Then 1 Else 0 End)  * 100 / Count(*) as Decimal(10,2) ) as Attrition_Percent 
		     From Hr_data 
			 Group by   CASE  
						 When Total_Working_years< 5 Then '0-4 Years'
			When Total_Working_years < 10  Then '5-10 Years'
		    When Total_Working_years<  15  Then '11-15 Years'
			Else '15+ Years'
			 END    ;	


-----------------------------High Risk Grouping ----------------------



 
SELECT 
  COUNT(*) AS High_Risk_Employees,
  SUM(CASE WHEN CF_Attrition_Count = 1 THEN 1 ELSE 0 END) AS Attritions,
  CAST(SUM(CASE WHEN CF_Attrition_Count = 1 THEN 1 ELSE 0 END)*100.0 / COUNT(*) AS DECIMAL(5,2)) AS Attrition_Rate
FROM Hr_data
WHERE cast ( Over_Time as float ) = 'Yes' 
  AND Years_Last_Promotion > 5
  AND Performance_Rating <= 2
  AND Total_Working_Years > 10;





