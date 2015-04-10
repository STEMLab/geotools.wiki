

Motivation:

Case insensitive search need to be improved to take advantage of store implementations

Contact:

[Mauricio Pazos](https://github.com/mauricio.pazos)

Tracker:

<https://osgeo-org.atlassian.net/browse/GEOT-2359>
Tagline:

improving the search conditions


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#NewILIKEstatement-Description)
-   [Status](#NewILIKEstatement-Status)
    -   [Tasks](#NewILIKEstatement-Tasks)








Description 
===========

Nowadays, the CQL module does not implement the ILIKE statement. The CQL specification only talks
about the LIKE statement so it is case-sensitive. Moreover, the GeoTool infrastructure (datastore,
sql encoders, etc) saves this limitations with the case insensitive functions which allow to
lowercase/uppercase an expression.  

toLowerCase(myAttribute) LIKE 'blah%'

Those functions are not supported at all by the sql encoders, so the filtering is performed
completely in memory. This approach saves the problem and works well for small datasets.
Additionally, the use of a toLowerCase or toUpperCase on an sql column will prevent using sql index
with the resultant low performance problem.

To take advantages of this new feature some geotools components should be changed.

To begin the impact analysis I copy below some comment taken from our e-mail list.

-   extend filter Interface (PropertyIsILike filter).
-   extend the interfaces to add matchCase to Like filters,
-   change filter parsers,
-   sql encoders
-   ....

Status 
======

This work has completed, voting results were not recorded:

-   [Andrea Aime](https://github.com/aaime)
-   [Ian Turton](https://github.com/ianturton)
-   [Justin Deoliveira](https://github.com/jdeolive)
-   [Jody Garnett](https://github.com/jodygarnett)
-   [Martin Desruisseaux](https://github.com/desruisseaux)
-   [Simone Giannecchini](https://github.com/simboss)

            | :white_check_mark: | :no_entry: | :warning:               | :negative_squared_cross_mark: |
------------|--------------------|------------|-------------------------|-------------------------------|
no progress | done               | impeded    | lack mandate/funds/time | volunteer needed              |


1.  :white_check_mark: PropertyIsLike.isMatchingCase() method available
2.  :white_check_mark: Update default implementation LikeFilterImpl
3.  :white_check_mark: Update the CQL or ECQL
    parser: [GEOT-2359](https://osgeo-org.atlassian.net/browse/GEOT-2359)
4.  :warning: Change the SQL
    Encoders: [GEOT-2426](https://osgeo-org.atlassian.net/browse/GEOT-2426)
5.  :white_check_mark: Update the user guide example

Technical debt:

-   [SQL Encoding for LikeFilter](SQL-Encoding-for-LikeFilter)




