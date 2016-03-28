[Aster Database](http://www.teradata.com/Teradata-Aster-Database/) includes a native [graph processing engine (SQL-GR)](http://www.teradata.com/SQL-GR-Engine/) designed to perform large-scale graph analysis on distributed graph (or network) structures. This data still lives in Aster database and, hence, is also available for processing with SQL and SQL-MR functions. In combination with SQL-GR it makes Aster a powerful platform for the best of breed approach to solving analytical problems on graphs and other network-like big data.

Aster SQL-GR functions offer wide range of graph analytics including analysis, discovery, and navigation. The names of the functions though sometimes look like a Wikipedia page on graph theory, which makes it harder answering questions like these:
*    What is the average shortest path within network and how these values are distributed?
*    What are the most prominent nodes of the network?
*    What are relationships between all neighbors of a certain node?
*    How are the certain nodes related to each other?

Below we demonstrate a novel approach to analyzing and working with graphs in Aster using R and **toaster** (version 0.5.1 or later) and show how to answer the questions like above not just simpler - but more natural.

### Graph Object
Teradata Aster is relational data store utilizing relational tables for all data structures. By convention, any graph in Aster is represented using two tables:
*   the vertices table must contain unique vertex key and optional columns with vertex attributes
*   the edges table must contain source and target columns (as foreign keys to the vertices table) and optional columns with edge attributes

Accordingly to this convention every SQL-GR function expects at minimum the following:
 * the vertex table, view or SQL query with the vertex key
 * the edges table, view or SQL query with target and source keys
 * if graph is directed or not
 * if edges have weight attribute

To simplify and streamline graph operations **toaster** introduces specialized graph object _toagraph_ in R. The _toagraph_ object encapsulates all information about graph in Aster without requiring database connection when created. In essence, it holds all metadata necessary to call up any of Aster SQL-GR functions, so every **toaster** graph function will rely on it. _toagraph_ contains the following metadata:
* _vertices_ the name of table or view, or SQL query representing the vertices
* _edges_ the name of table or view, or SQL query representing the edges
* _directed_ logical flag indicating if graph is directed or not
* _key_ the name of a unique column (key) in the vertex table or query
* _source_ the name of a source column in the edge table or query
* _target_ the name of a target column in the edge table or query
* _vertexAttrnames_ vector with the names of vertex attributes (optional)
* _edgeAttrnames_ vector with the names of edge attributes (optional)
* _vertexWhere_ a SQL expression to filter vertices inside WHERE clause (optional)
* _edgeWhere_ a SQL expression to filter edges inside WHERE clause (optional)

### **toaster** Graph Functions
Designed around concrete questions about graphs and by convention starting with verb _compute_  the 4 **toaster** graph functions are (as of version 0.5.1 that introduced graph features):
* _computeGraph_: materializes Aster graph or its subgraph as a _network_ object in R (for more about **network** package see [here](https://cran.r-project.org/web/packages/network/vignettes/networkVignette.pdf))
* _computeEgoGraph_: finds and materializes the neighborhoods of given order for each of given vertices.
* _computeGraphHistogram_: finds distributions of various graph metrics, such as shortest path, degree, centrality measures, etc.
* _computeGraphMetric_: finds top vertices (or all of them) ranked by the graph metrics (degree, clustering, centrality measures, etc.)

### Examples
In our examples we use [[Dallas Open data set|Demo and Examples#dallas-open-data-dataset]] that includes the graph of police officers. The edges between them were derived from the market basket analysis on police offense reports, where each report has up to two officers assigned to it. We will use the graph in all examples just by defining once this _toagraph_ object:
```r
policeGraphUn = toaGraph(vertices = "dallaspolice_officer_vertices", 
                         edges = "dallaspolice_officer_edges_un", 
                         directed = FALSE,
                         key = "officer", source = "officer1", target = "officer2", 
                         vertexAttrnames = c("offense_count"),
                         edgeAttrnames = c("weight"))
```
Next, we answer the questions above about this graph. To run examples in R you will need to install **toaster** and also use functions from the packages **network** and **GGally** (installed as dependencies with **toaster**).

### What is the average shortest path for police graph and how the shortest path values are distributed?
This is famous [Six degree of separation](https://en.wikipedia.org/wiki/Six_degrees_of_separation) concept (or [Six Degree of Kevin Bacon](https://en.wikipedia.org/wiki/Six_Degrees_of_Kevin_Bacon)) that introduces [Small World](https://en.wikipedia.org/wiki/Small-world_experiment) graphs in social networks. _computeGraphHistogram_ computes distributions over graph metrics, in particular, for the shortest paths calculated between all connected vertices. Then function createHistogram shows that police graph is indeed a small world network:
```r
hshortestpathPolice = computeGraphHistogram(conn, policeGraphUn, type='shortestpath',
                                numbins = 10)
createHistogram(hshortestpathPolice, 
                title = "Dallas Police Shortest Path Distribution", 
                xlab = "Distance", ylab = "Count",
                themeExtra = theme(axis.text.x = element_text(angle = 0)))
```
which yields this distribution:
![line plot by clusters](../wiki/images/Dallas-police-shortest-path-dist.png)