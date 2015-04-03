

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



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
DataStore ds = ...
Query query = ...
SimpleFeatureSource view = ds.getView( query );
```



After:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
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
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) (current OSGeo representative) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#RemoveDataStoregetViewmethod-Tasks}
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


1.  Apply patch from <http://jira.codehaus.org/browse/GEOT-3063> to trunk
    ![(tick)](images/icons/emoticons/check.png)




