[Aster Database](http://www.teradata.com/Teradata-Aster-Database/) includes powerful [graph engine](http://www.teradata.com/SQL-GR-Engine/) (SQL-GR) designed to perform large-scale analysis on distributed data representing graph (or network) structures. This data still lives in Aster database and, hence, is also available for processing using SQL and SQL-MR functions. Combined with SQL-GR that makes it a powerful combination for the best of breed approach to solving analytical problems on network-like big data.

 

Indeed, Aster SQL-GR analytical functions offer wide range of specialized functionality including graph analysis, discovery, and navigation. The function names may look like Wikipedia pages on graph theory, which does not help when faced with answering questions worded like these :

    What is the average shortest path within network and how these values are distributed?
    What are the most prominent nodes of the network?
    What are relationships between all neighbors for a certain node?
    How are the certain nodes related to each other?

In this article we demonstrate, without discounting SQL scripting with SQL-GR functions, a novel approach to working with Aster graphs - using R and open-source package toaster (version 0.5.1 or later) that makes answering questions like above not just simpler - but natural.