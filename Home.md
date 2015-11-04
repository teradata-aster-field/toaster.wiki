# toaster: Big Data Analytics with Teradata Aster Platform
**toaster** aims at combining power of Aster parallel and distributed database and analytical engine with versatility of R environment and its libraries. **toaster** functions accomplish this in 2 steps:
  1. compute results in Aster database
  2. use results to analyze and create visualizations in R


## Latest version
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

## Developer Resources
This project follows this development model of Git branching 
![branching model|thumbnail](http://nvie.com/img/git-model@2x.png)
that you can find in details [here](http://nvie.com/posts/a-successful-git-branching-model/).

![toAster icon|thumbnail](wiki/images/toaster-icon-by-Madison-Clarke.jpg)
----
<sub>toAster icon is courtesy of Madison Clarke</sub>

<sub>&copy; Gregory Kanevsky 2015</sub>
