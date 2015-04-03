

Contact:

AndreaAime

Tracker:

[GEOT-4444](http://jira.codehaus.org/browse/GEOT-4444)
Tagline:

Clean up shapefile store implementation







-   [Description](#Migrateshapefiletoshapefile-ng-Description)
-   [Status](#Migrateshapefiletoshapefile-ng-Status)
-   [Tasks](#Migrateshapefiletoshapefile-ng-Tasks)
-   [API Changes](#Migrateshapefiletoshapefile-ng-APIChanges)
    -   [Using ShapefileDataStore
        directly](#Migrateshapefiletoshapefile-ng-UsingShapefileDataStoredirectly)




Children:





Description {#Migrateshapefiletoshapefile-ng-Description}
===========

The current shapefile datastore is based on AbstractDataStore, a base class that while not
deprecated, is not favoured either for new implementation (the new reference being
ContentDataStore). The current implementation is brittle and harder than it should be to maintain,
and it's also based on two stores, the plain and indexed ones, that were never merged togheter,
effectively duplicating the effort to maintain the code.

The current shapefile-ng module, in unsupported, is based on ContentDataStore instead, providing a
set of advantages:

-   the base class is actively maintained and improved
-   cleaner implementation, with less classes, less duplication, better leveraging what the base
    library has to offer
-   tidied up set of constructors, smaller public interface, with behavior variants exposed as
    properties
-   cleaner package structure
-   several unused classes removed
-   unit tests migrated to JUnit 4
-   small performance improvements in the non indexed case (useful when reading from read only media
    or remote locations)

<div>

The change only affected the upper level, whilst the code reading shp/dbf/shx/fix/qix files has
remained largely untouched.


<div>

Migration wise, there are a few cases depending on how much the client code is linked to the
shapefile data store specific methods:


<div>

-   if the code creates the shapefile store by using either the factory or the DataStoreFinder no
    changes are needed, as the same parameters are exposed in the two stores
-   if the code manually creates the shapefile store using its constructors, changes will be
    required as the new code has a single constructor with the shapefile URL, and all other
    parameters are provided via setters instead
-   if the code uses methods specific to ShapefileDataStore some renames of the methods being called
    are in order


Status {#Migrateshapefiletoshapefile-ng-Status}
======

This proposal is open for discussion and voting.

Current voting status:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +1

Tasks {#Migrateshapefiletoshapefile-ng-Tasks}
=====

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


1.  ![(tick)](images/icons/emoticons/check.png) Rename gt-shapefile plugin as shapefile-old in
    unsupported land
2.  ![(tick)](images/icons/emoticons/check.png) Move shapefile-ng to plugins/shapefile
3.  ![(tick)](images/icons/emoticons/check.png) Transition any direct use of ShapefileDataStore to
    use of factory (done)
4.  Fix up the user guide upgrade instructions using BEFORE / AFTER examples as shown below\
    -   <http://docs.geotools.org/latest/userguide/tutorial/feature/csv2shp.html>
    -   [![(tick)](images/icons/emoticons/check.png) http://docs.geotools.org/latest/userguide/library/data/datastore.html](http://docs.geotools.org/latest/userguide/library/data/datastore.html)
    -   <http://docs.geotools.org/latest/userguide/welcome/upgrade.html>

5.  Initial pull request <https://github.com/geotools/geotools/pull/176>

API Changes {#Migrateshapefiletoshapefile-ng-APIChanges}
===========

Using ShapefileDataStore directly {#Migrateshapefiletoshapefile-ng-UsingShapefileDataStoredirectly}
---------------------------------

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
ShapefileDataStore store = new ShapefileDataStore(url, new URI("theNamespace"), /*memoryMapped*/ true);

store.setStringCharset(...);
store.setDbfTimeZone(...);
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
ShapefileDataStore store = new ShapefileDataStore(url);
store.setNamespace(new URI("theNamespace"));
store.setMemoryMapped(true);
store.setCharset(...);
store.setTimeZone(...);
```






