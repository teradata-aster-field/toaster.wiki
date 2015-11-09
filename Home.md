# toaster: Big Data Analytics with Teradata Aster Platform
[![Travis-CI Build Status](https://travis-ci.org/teradata-aster-field/toaster.svg?branch=master)](https://travis-ci.org/teradata-aster-field/toaster)
(https://codecov.io/github/teradata-aster-field/toaster?branch=master)
[![CRAN_Status_Badge](http://www.r-pkg.org/badges/version/toaster)](http://cran.r-project.org/package=toaster)

**toaster** aims at combining power of Aster parallel and distributed database and analytical engine with versatility of R environment and its libraries. **toaster** functions accomplish this in 2 steps:
  1. compute results in Aster database
  2. use results to analyze and create visualizations in R

## Getting Started
For the latest version you can install the toaster package from its github repository like this:

    ## install devtools, if you don’t already have the package
    install.packages(‘devtools’)

    ## install toaster from github
    install_github(‘teradata-aster-field/toaster’)

    ## load toaster (in scripts, console, etc)
    library(toaster)

Or download binary package [here](https://raw.githubusercontent.com/wiki/teradata-aster-field/toaster/downloads/toaster_0.3.1-1.zip). It’s temporarily not available on CRAN.

## Demo and Examples of using toaster
[[Demo data set with examples|Demo and Examples]]

## R Packages for Aster
Teradata offers official package [**TeradataAsterR**](http://www.teradata.com/Teradata-Aster-R/) that works with Aster. The goals and philosophy behind it and **toaster** are different and in many ways are complimentary. 

**TeradataAsterR** strives to project Aster functionality onto R environment using Aster Virtual Objects (virtual data frame, virtual list, etc.) as an intermediary form. The goal is to minimize or eliminate all together overhead of learning and manipulating Aster database artifacts (tables, SQL, SQL/MR, etc.) by offering data scientist familiar R objects and functions.

**toaster** aims at elevating Aster functionality to higher level functions that are reusable, general and delivering immediate value. It’s not about compatibility with conventional R objects and functions (but tries to look familiar if it doesn't create overhead). **toaster** brings dependencies from variety of other CRAN packages embracing best of breed approach. 

It was a matter of taste (and practical choice) to use R – it could have been Python or Julia instead – and it would still contain similar set of functions albeit different syntax and conventions. Yes, and **toaster** is open-source project hosted on github so it's available for cloning, forking, pull requests, etc.

Lastly, picture below illustrates some of the points and, of course, it’s neither precise nor complete and shouldn’t be taken literally.
![R Packages for Aster|thumbnail](wiki/images/toaster-vs-TeradataAsterR.png)

## Developer Resources
This project follows this development model of Git branching 
![branching model|thumbnail](http://nvie.com/img/git-model@2x.png)
that you can find in details [here](http://nvie.com/posts/a-successful-git-branching-model/).

![toAster icon|thumbnail](wiki/images/toaster-icon-by-Madison-Clarke.jpg)
----
<sub>toAster icon is courtesy of Madison Clarke</sub>

<sub>&copy; Gregory Kanevsky 2015</sub>
