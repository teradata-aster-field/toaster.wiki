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