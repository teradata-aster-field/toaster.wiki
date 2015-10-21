To run examples please download zip [here](wiki/downloads/baseball.zip) [here2](https://github.com/teradata-aster-field/toaster.wiki.git/wiki/downloads/baseball.zip) and extract data and scripts it contains into a directory on your machine; then run command 

    load_baseball_data.sh -h your_host_name -p port -d your_db_name -U username -w password

where Aster database _your_db_name_ is hosted on _your_host_name:port_ and accessed using _username_ and _password_.

Now you can run examples in [toaster_demo.R](wiki/downloads/toaster_demo.R)