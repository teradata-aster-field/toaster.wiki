### Baseball dataset
To run baseball examples please download zip [here](https://raw.githubusercontent.com/wiki/teradata-aster-field/toaster/downloads/baseball.zip) and extract data and scripts it contains into a directory on your machine; then run commmand:

    load_baseball_data.sh -h your_host_name -p port -d your_db_name -U username -w password

where Aster database _your_db_name_ is hosted on _your_host_name:port_ and accessed using _username_ and _password_.

### Dallas Open Data dataset
To run Dallas examples please download zip [here](https://raw.githubusercontent.com/wiki/teradata-aster-field/toaster/downloads/dallasopendata.zip), extract and run:

    load_dallas_data.sh -h your_host_name -p port -d your_db_name -U username -w password

Now you can run examples in [toaster_demo.R](https://raw.githubusercontent.com/wiki/teradata-aster-field/toaster/downloads/toaster_demo.R)