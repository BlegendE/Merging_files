/* cap input rows for the captured run */
options obs=100;

/* sample CSVs standing in for the two files the script imports */
filename ins "insurance.csv";
data _null_;
  file ins;
  put "Age,Gender,BMI,Children,Smoker,Charges";
  put "19,female,27.9,0,yes,16884.92";
  put "18,male,33.8,1,no,1725.55";
  put "28,male,33.0,3,no,4449.46";
  put "33,male,22.7,0,no,21984.47";
  put "32,male,28.9,0,no,3866.86";
  put "31,female,25.7,0,no,3756.62";
  put "46,female,33.4,1,no,8240.59";
  put "37,female,27.7,3,no,7281.51";
run;
filename ins clear;

filename card "CardioGoodFitness.csv";
data _null_;
  file card;
  put "Product,Age,Gender,Education,MaritalStatus,Usage,Fitness,Income,Miles";
  put "TM195,18,Male,14,Single,3,4,29562,112";
  put "TM195,19,Male,15,Single,2,3,31836,75";
  put "TM195,19,Female,14,Partnered,4,3,30699,66";
  put "TM195,28,Male,14,Single,5,4,40932,85";
  put "TM498,31,Female,16,Partnered,2,3,45480,64";
  put "TM498,33,Male,18,Single,4,5,62500,150";
  put "TM798,37,Female,16,Partnered,4,5,68220,180";
  put "TM798,46,Female,16,Single,3,4,55000,120";
run;
filename card clear;
