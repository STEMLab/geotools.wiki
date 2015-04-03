

Motivation:

Case insensitive search need to be improved to take advantage of store implementations

Contact:

[Mauricio Pazos](http://docs.codehaus.org/display/~mauricio.pazos)

Tracker:

<http://jira.codehaus.org/browse/GEOT-2359>
Tagline:

improving the search conditions


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#NewILIKEstatement-Description)
-   [Status](#NewILIKEstatement-Status)
    -   [Tasks](#NewILIKEstatement-Tasks)








Description {#NewILIKEstatement-Description}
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

Status {#NewILIKEstatement-Status}
======

This work has completed, voting results were not recorded:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive)
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#NewILIKEstatement-Tasks}
-----


 

no progress

![(tick)](images/icons/emoticons/check.png)

done

![(error)](images/icons/emoticons/error.png)

impeded

![(warning)](images/icons/emoticons/warning.png)

lack mandate/funds/time

![(question)](images/icons/emoticons/help_16.png)

volunteer needed


1.  ![(tick)](images/icons/emoticons/check.png) PropertyIsLike.isMatchingCase() method available
2.  ![(tick)](images/icons/emoticons/check.png) Update default implementation LikeFilterImpl
3.  ![(tick)](images/icons/emoticons/check.png) Update the CQL or ECQL
    parser: [GEOT-2359](http://jira.codehaus.org/browse/GEOT-2359)
4.  ![(warning)](images/icons/emoticons/warning.png) Change the SQL
    Encoders: [GEOT-2426](http://jira.codehaus.org/browse/GEOT-2426)
5.  ![(tick)](images/icons/emoticons/check.png) Update the user guide example

Technical debt:

-   [SQL Encoding for LikeFilter](SQL-Encoding-for-LikeFilter)




