

Motivation:

Removing a seldom used method from the core API

Contact:

mbedward

Tracker:

<http://jira.codehaus.org/browse/GEOT-3063>
Tagline:

Remove DataStore.getView method


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#RemoveDataStoregetViewmethod-Description)
    -   [API Changes](#RemoveDataStoregetViewmethod-APIChanges)
-   [Status](#RemoveDataStoregetViewmethod-Status)
    -   [Tasks](#RemoveDataStoregetViewmethod-Tasks)




Children:





Description {#RemoveDataStoregetViewmethod-Description}
===========

DataStore.getView(Query) returns a SimpleFeatureSource. The javadocs are a bit vague on the purpose
of this method. It doesn't seem to be used in GeoTools or GeoServer (aaime) although Jody says he
makes some use of it in uDig to get read-only views.

It is proposed to drop this method in 2.7 and replace it with a DataUtilities method.

Most DataStore implementations in the library are just mirroring AbstractDataStore.getView method
which returns a DefaultView. The exceptions are VersionedPostgisDataStore and WS\_DataStore which
throw an UnsupportedOperationException; and ContentDataStore which does something a bit different
(Jody ?).

The patch attached to the Jira issue moves the AbstractDataStore.getView method into DataUtilities,
renaming it to createView. It also updates the DataStore implementations other than the three
mentioned above. The patch has been tested against trunk.

API Changes {#RemoveDataStoregetViewmethod-APIChanges}
-----------

Before:



```java
DataStore ds = ...
Query query = ...
SimpleFeatureSource view = ds.getView( query );
```



After:



```java
DataStore ds = ...
Query query = ...
SimpleFeatureSource view = DataUtilities.createView( ds, query );
```



Status {#RemoveDataStoregetViewmethod-Status}
======

Done. Patch applied to 2.7.x

Voting was:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](https://github.com/mcrmcr) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](https://github.com/jodygarnett) (current OSGeo representative) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](https://github.com/simboss) +0

Tasks {#RemoveDataStoregetViewmethod-Tasks}
-----


 

no progress

:white_check_mark:

done

:no_entry:

impeded

:warning:

lack mandate/funds/time

:negative_squared_cross_mark:

volunteer needed


1.  Apply patch from <http://jira.codehaus.org/browse/GEOT-3063> to trunk
    :white_check_mark:




