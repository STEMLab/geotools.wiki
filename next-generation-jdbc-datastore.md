

Motivation:

Improve quality and maintainability of jdbc data stores.

Contact:

[Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-2056>
Tagline:

Next generation architecture for JDBC datastores.


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#NextGenerationJDBCDataStore-Description)
-   [Status](#NextGenerationJDBCDataStore-Status)
    -   [Supported Checklist](#NextGenerationJDBCDataStore-SupportedChecklist)
        -   [Module Rating](#NextGenerationJDBCDataStore-ModuleRating)
        -   [Test Coverage](#NextGenerationJDBCDataStore-TestCoverage)
    -   [Tasks](#NextGenerationJDBCDataStore-Tasks)
    -   [API Changes](#NextGenerationJDBCDataStore-APIChanges)
        -   [BEFORE](#NextGenerationJDBCDataStore-BEFORE)
        -   [AFTER](#NextGenerationJDBCDataStore-AFTER)
    -   [Documentation Changes](#NextGenerationJDBCDataStore-DocumentationChanges)
    -   [Module Changes](#NextGenerationJDBCDataStore-ModuleChanges)








Description {#NextGenerationJDBCDataStore-Description}
===========

This proposal presents the plan to use a new set of support classes for jdbc based data stores. The
motivation/benefits being:

-   Reduce the work to implement new datastores
-   Cut down code duplication due to copying from PostGIS
-   Increase quality among all database backends including security, perormance, and testing

In the current jdbc data store architecture a set of base classes (`JDBCDataStore` is subclassed for
each implementation. Various methods are overridden to customize for each specific backend database.

In the new architecture, there is a single JDBCDataStore class, and in fact it is marked final to
prevent subclassing. To customize for each data base implementation the notion of a "dialect" (taken
from the hibernate architecture) is introduced.

The dialect interface encapsulates all the operations specific to a particular database
implementation.

Status {#NextGenerationJDBCDataStore-Status}
======

Elements of this proposal were committed to 2.6.x (and the former implementation should be slated
for retirement in 2.7.x or 2.8.x):

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1

Supported Checklist {#NextGenerationJDBCDataStore-SupportedChecklist}
-------------------

### Module Rating {#NextGenerationJDBCDataStore-ModuleRating}

Using the 5 start module rating system:

![(star)](images/icons/emoticons/star_yellow.png) IP Check - Good to go. No missing headers.
![(tick)](images/icons/emoticons/check.png)

![(star)](images/icons/emoticons/star_yellow.png) Releasable - No blocking issues in JIRA.
![(tick)](images/icons/emoticons/check.png)

![(star)](images/icons/emoticons/star_yellow.png) Used - GeoServer trunk has moved to using jdbc=ng
modules ![(tick)](images/icons/emoticons/check.png)

![(star)](images/icons/emoticons/star_yellow.png) Optimized - On par with old modules.
![(tick)](images/icons/emoticons/check.png)

![(star)](images/icons/emoticons/star_yellow.png) Supported - Well maintained, still lacks some user
docs. ![(error)](images/icons/emoticons/error.png)

Rating = 4/5

### Test Coverage {#NextGenerationJDBCDataStore-TestCoverage}

![](attachments/107347978/123895860.jpg)

Note: This is somewhat inaccurate since it only shows the test results of the non prepared statement
path. So in actuality test coverage is higher. But regardless it meets the requirements.

Tasks {#NextGenerationJDBCDataStore-Tasks}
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


1.  API changed based on BEFORE / AFTER ![(tick)](images/icons/emoticons/check.png)
2.  Module restructuring
3.  Update wiki (both module matrix and upgrade to to 2.5 pages)
4.  Update the user guide ![(tick)](images/icons/emoticons/check.png)
5.  Update or provided sample code in demo
6.  review user documentation

API Changes {#NextGenerationJDBCDataStore-APIChanges}
-----------

There are no api changes from the client point of view. The dialect api is a private api for
developers, not for users. The regular datastore api remains uncahnged.

### BEFORE {#NextGenerationJDBCDataStore-BEFORE}



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public class OracleDataStore extends JDBCDataStore {

   ...

   //override getFeatureReader
   public FeatureReader getFeatureReader(...) {
      ...
   }   
}
```



### AFTER {#NextGenerationJDBCDataStore-AFTER}



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public final class JDBCDataStore {

  //dialect
  SQLDialect dialect;

  public FeatureReader getFeatureReader( ... ) {
    //boiler plate stuff

    //bulid up sql, delegating to dialect for specifics

    //run query and return a feature reader
  }
}
```



Documentation Changes {#NextGenerationJDBCDataStore-DocumentationChanges}
---------------------

Documentation for JDBC datstores will need to be updated for the new modules. Basically everything
under:

<http://docs.codehaus.org/display/GEOTDOC/11+JDBC>

Module Changes {#NextGenerationJDBCDataStore-ModuleChanges}
--------------

Currently all the new code lives in the unsupported module. And all the old code remains in library
and plugin:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
library/
 jdbc/

plugin/
  postgis/
  db2/

unsupported/
 jdbc-ng/
   jdbc-core
   jdbc-h2/
   jdbc-oracle/
   jdbc-mysql/
   jdbc-postgis/
```



The following module structure is proposed:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
library/
  jdbc/ (merged with what was unsupported/jdbc-ng/jdbc-core)

plugin/
  jdbc/
    jdbc-db2/
    jdbc-h2/
    jdbc-postgis/
    jdbc-oracle/

unsupported/
  postgis/
  oracle/
```






Attachments: {#attachments .pageSectionTitle}
------------



![](images/icons/bullet_blue.gif) [tc.jpg](attachments/107347978/123895860.jpg) (image/jpeg)\





