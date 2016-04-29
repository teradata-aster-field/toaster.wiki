### Git Branching Model
This project follows this development model of Git branching 
![branching model|thumbnail](http://nvie.com/img/git-model@2x.png)
that you can find in details [here](http://nvie.com/posts/a-successful-git-branching-model/).

This means that `master` branch always contains latest released version of **toaster**. New feature work belong to dedicated feature branch (one branch per feature) created off the `develop` branch. Please use Pull Request on feature branch to merge it into `develop` branch.

### Branching and Pull Request with GitHub
* [Using Pull Requests](https://help.github.com/articles/using-pull-requests/)
* [Forking a Repo](https://help.github.com/articles/fork-a-repo/)
* [Git fork vs. git clone](http://stackoverflow.com/questions/6286571/are-git-forks-actually-git-clones/6286877#6286877)
* [Pull Request Tutorial](https://yangsu.github.io/pull-request-tutorial/)
* [How do a GitHub Pull Request](http://stackoverflow.com/questions/14680711/how-to-do-a-github-pull-request#)
* [Understanding the GitHub Flow](https://guides.github.com/introduction/flow/)

### Coding Style
We follow [Google's R Style Guide](https://google.github.io/styleguide/Rguide.xml) with exception of assignment operator - **toaster** prefers using of `=` instead of `<-` for variable assignment but keeps `<-` in function name assignment. One useful discussion with more links is [here](https://csgillespie.wordpress.com/2010/11/16/assignment-operators-in-r-vs/).

### Source Code Files
Every `compute` function belongs to its own file. Sometimes such file contains a family of closely related `compute` functions (e.g. `computeTfIdf.R`). `create` (plotting) functions are placed together into files with many related functions. So far, there are 2 files `plotting.R` and `plottingKmeans.R`.

### Writing Tests
[[Testing Guidelines and Examples]]