# toaster: Big Data Analytics with Teradata Aster Platform
[![Travis-CI Build Status](https://travis-ci.org/teradata-aster-field/toaster.svg?branch=master)](https://travis-ci.org/teradata-aster-field/toaster)
[![CRAN_Status_Badge](http://www.r-pkg.org/badges/version/toaster)](http://cran.r-project.org/package=toaster)
![toAster icon|thumbnail](wiki/images/toaster-icon-by-Madison-Clarke-compact.jpg)

**toaster** aims at combining powers of [Aster parallel and distributed database](http://www.teradata.com/Teradata-Aster/overview/), its [analytical engines](http://www.teradata.com/products-and-services/analytics-from-aster-overview) with versatility of R. **toaster** functions accomplish this in 2 steps:
  1. compute results in Aster database
  2. use results to analyze and create visualizations in R

## Getting Started
### Install from CRAN
The latest released version of **toaster** is available from CRAN [here](https://cran.r-project.org/web/packages/toaster/index.html). Install this version in R with:
```r
install.packages("toaster")
```
### Install from GitHub
For the latest development version from GitHub repository use commands:
```r
## install devtools, if you don’t already have the package
install.packages(‘devtools’)

## install toaster from github
install_github(‘teradata-aster-field/toaster’)
```
### Using package
In R to use the package functions without name prefix like *toaster::* first run command
```r
## load the namespace of toaster and attach it on the search list
library(toaster)
```
### ODBC Driver
[[ODBC Driver and DSN]]

**toaster** depends on package **RODBC** to connect to Aster. It uses its connection object:
```r
dsn = "MyAsterDbDSN"
conn = odbcConnect(dsn)
```
Or connect without defining an ODBC data source (Aster ODBC driver must still be installed):
```r
conn = odbcDriverConnect(connection="driver={Aster ODBC Driver};server=xx.xx.xx.xx;port=2406;database=beehive;uid=beehive;pwd=beehive",
                         interpretDot=TRUE)
```
Either method creates valid ODBC connection object:
```r
odbcGetInfo(conn)
#> RODBC Connection 1
#> Details:
#>   case=nochange
#>   DRIVER={Aster ODBC Driver}
#>   DATABASE=beehive
#>   PORT=2406
#>   PWD=******
#>   SERVER=xx.xx.xx.xx
#>   UID=beehive
```

### Demo datasets to run examples
[[Demo data sets to run examples|Demo and Examples]]

### Getting started with **toaster**
[[Intro to toaster with examples|toaster Intro]]

## In-Depth Topics with toaster 
[[K-means with Aster and toaster|K-means examples]]

[[Fast Track to Aster Graph Database with R and toaster|Fast Track to Aster Graphs]]

[[Scripting Parallel Jobs on Aster in R|Scripting Parallel Jobs on Aster in R]]

### RPubs

[K-means with toaster](http://rpubs.com/grigory/toaster-kmeans)

[Aster Graphs with toaster](http://rpubs.com/grigory/graphs)

[Scripting Jobs in R to Run in Parallel on Aster](http://rpubs.com/grigory/parallelAsterWithR)

## R Packages for Aster
Teradata offers official package [**TeradataAsterR**](http://www.teradata.com/Teradata-Aster-R/) that works with Aster. The goals and philosophy behind it and **toaster** are different and in many ways are complimentary. 

**TeradataAsterR** strives to project Aster functionality onto R environment using Aster Virtual Objects (virtual data frame, virtual list, etc.) as an intermediary form. The goal is to minimize or eliminate all together overhead of learning and manipulating Aster database artifacts (tables, SQL, SQL/MR, etc.) by offering data scientist familiar R objects and functions.

**toaster** aims at elevating Aster functionality to higher level functions that are reusable, general and delivering immediate value. It’s not about compatibility with conventional R objects and functions (but tries to look familiar if it doesn't create overhead). **toaster** brings dependencies from variety of other CRAN packages embracing best of breed approach. 

It was a matter of taste (and practical choice) to use R – it could have been Python or Julia instead – and it would still contain similar set of functions albeit different syntax and conventions. Yes, and **toaster** is open-source project hosted on github so it's available for cloning, forking, pull requests, etc.

Lastly, picture below illustrates some of the points and, of course, it’s neither precise nor complete and shouldn’t be taken literally.
![R Packages for Aster|thumbnail](wiki/images/toaster-vs-TeradataAsterR.png)

## Developer Resources
### Git Branching Model
This project follows this development model of Git branching 
![branching model|thumbnail](http://nvie.com/img/git-model@2x.png)
that you can find in details [here](http://nvie.com/posts/a-successful-git-branching-model/).

This means that `master` branch always contains latest released version of **toaster**. New feature work belong to dedicated feature branch (one branch per feature) created off the `develop` branch. Please use Pull Request on feature branch to merge it into `develop` branch.

### Coding Style
We follow [Google's R Style Guide](https://google.github.io/styleguide/Rguide.xml) with exception of assignment operator - **toaster** prefers using of `=` instead of `<-` for variable assignment but keeps `<-` in function name assignment. One useful discussion with more links is [here](https://csgillespie.wordpress.com/2010/11/16/assignment-operators-in-r-vs/).

### Source Code Files
Every `compute` function belongs to its own file. Sometimes such file contains a family of closely related `compute` functions (e.g. `computeTfIdf.R`). `create` (plotting) functions are placed together into files with many related functions. So far, there are 2 files `plotting.R` and `plottingKmeans.R`.

### Writing Tests
[[Testing Guidelines and Examples]]
----
<sub>toAster icon is courtesy of Madison Clarke</sub>