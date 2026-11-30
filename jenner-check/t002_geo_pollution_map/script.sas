libname air '.';
run;

/* load table environment*/
data air.environment;
	infile datalines dlm=','  firstobs=2;
	length Station_Name $50;
  format Station_Name $50. ;
  informat Station_Name $50.;
	input Station_Id Station_Name $ Latitude Longitude Pollutant $ Measure_Date yymmdd10.  Hourofday  month Day_name $ Pollution AQI P $ Pollutants $50.;
	format Measure_Date yymmdd10.;
	p = strip(tranwrd(Pollutant,'"', ''));
	if P='Sulphur' then Pollutants='Sulphur Oxide';
	else if P='Nitroge' then Pollutants='Nitrogen Oxides';
	else if P='Fine Pa' then Pollutants='Fine Particle Matters';
	else Pollutants = P;
	Station = strip(tranwrd(Station_Name,'"', ''));
	drop Station_Name;
	drop Pollutant;
	drop P;
	
datalines;
Station_Id,Station_Name,Latitude,Longitude,Pollutant,Measure_Date,Hourofday,month,Day_name,Pollution,AQI,P,Pollutants
31,"Toronto Downtown",43.66,-79.39,"Sulphur Dioxide",2020-03-14,3,3,Mon,7.8,1,x,y
31,"Toronto Downtown",43.66,-79.39,"Sulphur Dioxide",2020-03-13,9,3,Mon,21.9,4,x,y
31,"Toronto Downtown",43.66,-79.39,"Sulphur Dioxide",2020-03-12,15,3,Mon,5.5,1,x,y
31,"Toronto Downtown",43.66,-79.39,"Sulphur Dioxide",2020-03-11,21,3,Mon,1.6,5,x,y
31,"Toronto Downtown",43.66,-79.39,"Nitrogen Dioxide",2020-03-14,3,3,Mon,27.6,1,x,y
31,"Toronto Downtown",43.66,-79.39,"Nitrogen Dioxide",2020-03-13,9,3,Mon,7.4,5,x,y
31,"Toronto Downtown",43.66,-79.39,"Nitrogen Dioxide",2020-03-12,15,3,Mon,11.4,2,x,y
31,"Toronto Downtown",43.66,-79.39,"Nitrogen Dioxide",2020-03-11,21,3,Mon,25.0,3,x,y
31,"Toronto Downtown",43.66,-79.39,"Fine Particulate Matter",2020-03-14,3,3,Mon,7.2,1,x,y
31,"Toronto Downtown",43.66,-79.39,"Fine Particulate Matter",2020-03-13,9,3,Mon,25.0,3,x,y
31,"Toronto Downtown",43.66,-79.39,"Fine Particulate Matter",2020-03-12,15,3,Mon,24.2,2,x,y
31,"Toronto Downtown",43.66,-79.39,"Fine Particulate Matter",2020-03-11,21,3,Mon,5.8,3,x,y
31,"Toronto Downtown",43.66,-79.39,"Ozone",2020-03-14,3,3,Mon,19.2,6,x,y
31,"Toronto Downtown",43.66,-79.39,"Ozone",2020-03-13,9,3,Mon,28.9,3,x,y
31,"Toronto Downtown",43.66,-79.39,"Ozone",2020-03-12,15,3,Mon,3.5,5,x,y
31,"Toronto Downtown",43.66,-79.39,"Ozone",2020-03-11,21,3,Mon,10.8,4,x,y
33,"Ottawa Downtown",45.43,-75.69,"Sulphur Dioxide",2020-03-14,3,3,Mon,15.7,2,x,y
33,"Ottawa Downtown",45.43,-75.69,"Sulphur Dioxide",2020-03-13,9,3,Mon,8.2,3,x,y
33,"Ottawa Downtown",45.43,-75.69,"Sulphur Dioxide",2020-03-12,15,3,Mon,3.6,5,x,y
33,"Ottawa Downtown",45.43,-75.69,"Sulphur Dioxide",2020-03-11,21,3,Mon,25.4,1,x,y
33,"Ottawa Downtown",45.43,-75.69,"Nitrogen Dioxide",2020-03-14,3,3,Mon,27.4,5,x,y
33,"Ottawa Downtown",45.43,-75.69,"Nitrogen Dioxide",2020-03-13,9,3,Mon,21.4,3,x,y
33,"Ottawa Downtown",45.43,-75.69,"Nitrogen Dioxide",2020-03-12,15,3,Mon,25.6,5,x,y
33,"Ottawa Downtown",45.43,-75.69,"Nitrogen Dioxide",2020-03-11,21,3,Mon,6.7,4,x,y
33,"Ottawa Downtown",45.43,-75.69,"Fine Particulate Matter",2020-03-14,3,3,Mon,18.4,4,x,y
33,"Ottawa Downtown",45.43,-75.69,"Fine Particulate Matter",2020-03-13,9,3,Mon,14.1,2,x,y
33,"Ottawa Downtown",45.43,-75.69,"Fine Particulate Matter",2020-03-12,15,3,Mon,9.8,1,x,y
33,"Ottawa Downtown",45.43,-75.69,"Fine Particulate Matter",2020-03-11,21,3,Mon,3.4,4,x,y
33,"Ottawa Downtown",45.43,-75.69,"Ozone",2020-03-14,3,3,Mon,19.2,3,x,y
33,"Ottawa Downtown",45.43,-75.69,"Ozone",2020-03-13,9,3,Mon,16.0,6,x,y
33,"Ottawa Downtown",45.43,-75.69,"Ozone",2020-03-12,15,3,Mon,14.7,3,x,y
33,"Ottawa Downtown",45.43,-75.69,"Ozone",2020-03-11,21,3,Mon,5.2,6,x,y
44,"Hamilton Downtown",43.25,-79.86,"Sulphur Dioxide",2020-03-14,3,3,Mon,6.7,4,x,y
44,"Hamilton Downtown",43.25,-79.86,"Sulphur Dioxide",2020-03-13,9,3,Mon,27.5,6,x,y
44,"Hamilton Downtown",43.25,-79.86,"Sulphur Dioxide",2020-03-12,15,3,Mon,19.3,3,x,y
44,"Hamilton Downtown",43.25,-79.86,"Sulphur Dioxide",2020-03-11,21,3,Mon,6.3,4,x,y
44,"Hamilton Downtown",43.25,-79.86,"Nitrogen Dioxide",2020-03-14,3,3,Mon,22.7,3,x,y
44,"Hamilton Downtown",43.25,-79.86,"Nitrogen Dioxide",2020-03-13,9,3,Mon,19.4,2,x,y
44,"Hamilton Downtown",43.25,-79.86,"Nitrogen Dioxide",2020-03-12,15,3,Mon,27.2,1,x,y
44,"Hamilton Downtown",43.25,-79.86,"Nitrogen Dioxide",2020-03-11,21,3,Mon,25.3,6,x,y
44,"Hamilton Downtown",43.25,-79.86,"Fine Particulate Matter",2020-03-14,3,3,Mon,7.6,5,x,y
44,"Hamilton Downtown",43.25,-79.86,"Fine Particulate Matter",2020-03-13,9,3,Mon,18.8,2,x,y
44,"Hamilton Downtown",43.25,-79.86,"Fine Particulate Matter",2020-03-12,15,3,Mon,4.5,2,x,y
44,"Hamilton Downtown",43.25,-79.86,"Fine Particulate Matter",2020-03-11,21,3,Mon,9.4,1,x,y
44,"Hamilton Downtown",43.25,-79.86,"Ozone",2020-03-14,3,3,Mon,2.2,6,x,y
44,"Hamilton Downtown",43.25,-79.86,"Ozone",2020-03-13,9,3,Mon,3.4,3,x,y
44,"Hamilton Downtown",43.25,-79.86,"Ozone",2020-03-12,15,3,Mon,22.3,3,x,y
44,"Hamilton Downtown",43.25,-79.86,"Ozone",2020-03-11,21,3,Mon,1.5,3,x,y
12,"Sudbury",46.49,-81.0,"Sulphur Dioxide",2020-03-14,3,3,Mon,10.3,2,x,y
12,"Sudbury",46.49,-81.0,"Sulphur Dioxide",2020-03-13,9,3,Mon,23.5,4,x,y
12,"Sudbury",46.49,-81.0,"Sulphur Dioxide",2020-03-12,15,3,Mon,26.0,5,x,y
12,"Sudbury",46.49,-81.0,"Sulphur Dioxide",2020-03-11,21,3,Mon,20.7,1,x,y
12,"Sudbury",46.49,-81.0,"Nitrogen Dioxide",2020-03-14,3,3,Mon,9.5,2,x,y
12,"Sudbury",46.49,-81.0,"Nitrogen Dioxide",2020-03-13,9,3,Mon,26.9,3,x,y
12,"Sudbury",46.49,-81.0,"Nitrogen Dioxide",2020-03-12,15,3,Mon,5.0,4,x,y
12,"Sudbury",46.49,-81.0,"Nitrogen Dioxide",2020-03-11,21,3,Mon,18.4,2,x,y
12,"Sudbury",46.49,-81.0,"Fine Particulate Matter",2020-03-14,3,3,Mon,10.6,1,x,y
12,"Sudbury",46.49,-81.0,"Fine Particulate Matter",2020-03-13,9,3,Mon,11.5,4,x,y
12,"Sudbury",46.49,-81.0,"Fine Particulate Matter",2020-03-12,15,3,Mon,5.9,3,x,y
12,"Sudbury",46.49,-81.0,"Fine Particulate Matter",2020-03-11,21,3,Mon,29.9,5,x,y
12,"Sudbury",46.49,-81.0,"Ozone",2020-03-14,3,3,Mon,3.8,2,x,y
12,"Sudbury",46.49,-81.0,"Ozone",2020-03-13,9,3,Mon,13.3,2,x,y
12,"Sudbury",46.49,-81.0,"Ozone",2020-03-12,15,3,Mon,4.3,1,x,y
12,"Sudbury",46.49,-81.0,"Ozone",2020-03-11,21,3,Mon,2.6,2,x,y
;
run;


/* create table Geographical Pollution Distribution*/
proc SQL;
create table air.GeoPollution as 
	select  Station,
			avg(Latitude) as Latitude,
			avg(Longitude) as Longitude,
			AVG(Pollution) as Geo_Pollution
		from air.environment
		group by Station
	;
quit;


/* Print Geographical Pollution Distribution a Report*/
ODS PDF file = "Geographical Pollution Distribution.PDF";

/* Print Geographical Pollution Distribution map*/
ods graphics / reset width=6.4in height=4.8in;

proc sgmap plotdata=AIR.GEOPOLLUTION;
	esrimap url='http://server.arcgisonline.com/arcgis/rest/services/World_Street_Map/MapServer';
	title 'Air Pollution Distribution in Ontario';
	bubble x=Longitude y=Latitude size=Geo_Pollution/ group=Station 
		transparency=0.37 name="bubblePlot";
	keylegend "bubblePlot" / title='Station';
run;

/* Print Geographical Distribution Table*/
proc print data=air.GeoPollution;
run;
ODS PDF close; 
quit;


