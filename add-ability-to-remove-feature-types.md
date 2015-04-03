

Motivation:

Complete the schema management API with a remove schema call

Contact:

[D](http://docs.codehaus.org/display/~username)aniele Romagnoli

Tracker:


Error rendering macro 'jira' : Unable to locate JIRA server for this macro. It may be due to
Application Link configuration.


Tagline:

We add, we update... we don't remove?



-   [Description](#Addabilitytoremovefeaturetypes-Description)
-   [Status](#Addabilitytoremovefeaturetypes-Status)
    -   [Tasks](#Addabilitytoremovefeaturetypes-Tasks)


Description {#Addabilitytoremovefeaturetypes-Description}
===========

The current DataAccess/DataStore API provides means to create and update a schema, but not a way to
remove it.\
 The DataAccess interface will be modified as follows:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interface DataAccess {
    ...
    /**
     * Used to permanently remove a schema from the underlying storage
     * <p>
     * This functionality is similar to an "drop table" statement in SQL. Implementation
     * is optional; it may not be supported by all servers or files.
     * @param typeName
     * @throws IOException if the operation failed
     * @throws UnsupportedOperation if functionality is not available
     */
    void removeSchema(Name typeName) throws IOException;
    ...
}
```



Whilst the DataStore interface will see the following new method:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interface DataStore {
    ...
    /**
     * Used to permanently remove a schema from the underlying storage
     * <p>
     * This functionality is similar to an "drop table" statement in SQL. Implementation
     * is optional; it may not be supported by all servers or files.
     * @param typeName
     * @throws IOException if the operation failed
     * @throws UnsupportedOperation if functionality is not available
     */
    void removeSchema(String typeName) throws IOException;
    ...
}
```



The code base will be modified, on trunk only, so that the new methods are implemented by throwing
an UnsupportedOperationException in the common base classes, and making sure all the code base keeps
on building.\
 Moreover, the support to actually drop the schemas will be implemented in the JDBC data stores.

Status {#Addabilitytoremovefeaturetypes-Status}
======

This proposal was approved, but has been on hold waiting funding:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton +1](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +1

Tasks {#Addabilitytoremovefeaturetypes-Tasks}
-----

*This section is used to make sure your proposal is complete (did you remember documentation?) and
has enough paid or volunteer time lined up to be a success*


 

no progress

![(tick)](images/icons/emoticons/check.png)

done

![(error)](images/icons/emoticons/error.png)

impeded

![(warning)](images/icons/emoticons/warning.png)

lack mandate/funds/time

![(question)](images/icons/emoticons/help_16.png)

volunteer needed


1.  DataStore API changed based on Description\
    1.  ![(tick)](images/icons/emoticons/check.png)Update Interfaces
    2.  ![(tick)](images/icons/emoticons/check.png)Unsupported Operation for ContentDataStore and
        AbstractDataStore

2.  Implement for JDBCDataStore
    1.  ![(tick)](images/icons/emoticons/check.png) Implement using drop table
    2.  ![(warning)](images/icons/emoticons/warning.png)Individual Dialects may need additional
        hooks to allow for spatial index maintenance, geometry columns and so on
    3.  [![(tick)](images/icons/emoticons/check.png) https://github.com/geotools/geotools/pull/308](https://github.com/geotools/geotools/pull/308)

3.  ![(warning)](images/icons/emoticons/warning.png)User Guide - datastore code example
4.  Implement Shapefile DataStore
    1.  ![(warning)](images/icons/emoticons/warning.png) Implementation will need to remove
        associated sidecar files
    2.  <https://jira.codehaus.org/browse/GEOT-4613>

5.  Implement DirectoryDataStore
    1.  ![(warning)](images/icons/emoticons/warning.png)Implementation will need to delegate to
        FileDataStore (and may require API change)

6.  ![(warning)](images/icons/emoticons/warning.png) Implement PropertyDataStore
7.  ![(warning)](images/icons/emoticons/warning.png)Backport JDBCDataStore implementation to stable
    series




