Proposal: Implement a pure java Dbase indexing to optimize shapefile access.

* Contact: [Alvaro Huarte](https://github.com/ahuarte47)
* Tracker: 
* TLDR: Optimize shapefile filter access
* Branch: <https://github.com/geotools/geotools/compare/master...ahuarte47:GEOS-6842_CdxDbaseIndex>

# Description

The goal of this work is to implement a pure java Dbase indexing to optimize shapefile access. Now, the shapefile provider read all features from data file in order to resolve a filter (When it does not contain spatial or fid items).

I would propose a new set of classes to revolve a filter (Initially to resolve pure alphanumeric filters, but it is feasible integrate spatial filters) using an optional Dbase-index file. The code defines a few set of interfaces and classes that we can override for each format required.

I have implemented the CDX-index file reader, and I get great performance compared than current bruteforce behavior. The code evaluate the filter for each node managed in the Dbase-index file and save valid records in a temporary buffer. 

The code provides a filter visitor (**ExpressionFilterExtractor**- https://github.com/geotools/geotools/compare/master...ahuarte47:GEOS-6842_CdxDbaseIndex#diff-85ae7e3b6775037cecf9d03d71b0b392R49) that resolve the expression for each key-value pair present in the tree.

I need to define a new interface (**ComplexPropertyAccessor**: https://github.com/geotools/geotools/compare/master...ahuarte47:GEOS-6842_CdxDbaseIndex#diff-d2129eb2eeb1ed825c6629b259a37036R26) and few classes to do this. The evaluation of the node manages a property array and I dont have a SimpleFeature to be extracted by a registered property accessor (https://github.com/geotools/geotools/compare/master...ahuarte47:GEOS-6842_CdxDbaseIndex#diff-64fb2627fc755c5476255100d6668b77R47). This new interface is generic and it can be useful add it to default list of registered property accessors.

Also, the **IndexManager** class now inherits from a new **DbaseIndexManager** class (https://github.com/geotools/geotools/compare/master...ahuarte47:GEOS-6842_CdxDbaseIndex#diff-d3c9fd1ed12da228db3062e72a935b33R44) who manages the alphanumeric indexing, and avoiding edit current **IndexManager** class as far as possible.

As I said, the code only supports CDX-index files generated with foxpro (Our client uses this format) but It is possible write mdx, ndx or idx file managers implementing a new little set of interfaces (http://www.clicketyclick.dk/databases/xbase/format/)

In order to support full integration of spatial and alphanumeric filters I am developing an experimental branch (See: https://github.com/geotools/geotools/compare/master...ahuarte47:GEOS-6842_CdxDbaseIndex-Full).

# Status

Choose one of:

* [x] Under Discussion
* [x] In Progress
* [ ] Completed
* [ ] Rejected,
* [ ] Deferred

Voting:

* Andrea Aime
* Ben Caradoc-Davies
* Christian Mueller
* Ian Turton
* Justin Deoliveira
* Jody Garnett
* Simone Giannecchini

# Tasks

1. Full integration of spatial and alphanumeric filters, more resources?. The code needs more work and tests.

# API Change

New interfaces and classes

* New **ComplexPropertyAccessor** interface and **ComplexPropertyAccessorFactory** class that uses it.
* **IndexManager** class inherits from new **DbaseIndexManager** class.
