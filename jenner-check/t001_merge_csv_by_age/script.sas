/*importing the file to SAS*/
PROC IMPORT OUT= WORK.Bright 
            DATAFILE= "insurance.csv" 
            DBMS=CSV REPLACE;
     GETNAMES=YES;
     DATAROW=2;
run;


	 PROC IMPORT OUT= WORK.Bright1 
            DATAFILE= "CardioGoodFitness.csv" 
            DBMS=CSV REPLACE;
     GETNAMES=YES;
     DATAROW=2; 
run;




/*Sorting Data*/
proc sort data=Work.Bright; by Age; run;
proc sort data=Work.Bright1; by Age; run;


/*Merging data by Age Column*/
data combined;
merge Bright
	  Bright1;
by Age; 
run;
