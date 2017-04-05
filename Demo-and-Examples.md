### Baseball dataset
The baseball dataset is a subset of [Lahman's Baseball Database](http://www.seanlahman.com/baseball-archive/statistics/) maintained by [Sean Lahman](http://seanlahman.com/). Detailed master dictionary can be found on github [here](https://github.com/chadwickbureau/baseballdatabank/blob/master/core/readme2014.txt).

To run baseball examples please download zip [here](https://raw.githubusercontent.com/wiki/teradata-aster-field/toaster/downloads/baseball.zip) and extract data and scripts it contains into a directory on your machine; then run commmand:

    load_baseball_data.sh -h your_host_name -p port -d your_db_name -U username -w password

where Aster database _your_db_name_ is hosted on _your_host_name:port_ and accessed using _username_ and _password_.

The baseball dataset is suitable for the following types of analysis (non-exhaustive list):
 * basic exploratory analysis
 * correlation and regression analysis
 * multi-variate analysis
 * affinity analysis (market basket analysis)
 * any type of baseball statistical analysis based on detailed player and team **season** stats

### Dallas Open Data dataset
To run Dallas examples please download zip [here](https://raw.githubusercontent.com/wiki/teradata-aster-field/toaster/downloads/dallasopendata.zip), extract and run:

    load_dallas_data.sh -h your_host_name -p port -d your_db_name -U username -w password

Now you can run examples in [toaster_demo.R](https://raw.githubusercontent.com/wiki/teradata-aster-field/toaster/downloads/toaster_demo.R)

Dallas Open Data consists of two independent subsets:
 1. Building Inspection Permits (*Building_Inspection_Master_Permits.csv*)
 2. Police Reports (*Police_Bulk_Data.csv* and *Bulk_Police_Narrative.csv*)

#### Building Inspection Permits
This is a table that contains Dallas building permits from January 2, 2012 to May 31, 2014 - 91,683 in total.
Each permit record contains:
 - Permit No (unique id)
 - Permit Type 
 - Issued (date)
 - Mapsco code
 - Contractor (text field with name, address, etc.)
 - Value (US$)
 - Area code
 - Work Description (text)
 - Land Use
 - Address
 - Geo Location
 - Zip code

Permit records are recommended for analysis types:
 - geo analytics
 - clustering
 - text analytics
 - exploratory analysis
 - trend and time series analysis