

Motivation:

The Grid Coverage Exchange specification is dead; we need a replacement along the lines of DataStore

Contact:

[Simone Giannecchini](http://docs.codehaus.org/display/~simboss), [Jody
Garnett](http://docs.codehaus.org/display/~jive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-XXXX>

Tagline:

GCE is dead, lets move on


This page describes the work that is being carried out in order to replace the actual GCE API with a
new one. For the moment it just tries to capture what people are doing as well as the various
opinions and feedback.

Description {#ReplacingtheOLDGCEinterfaces-Description}
-----------

This proposal:

-   introduces new interface in a manner consistent with [Data Access Design
    Goals](Data-Access-Design-Goals)
-   where possible abstractions and method names are taken from various OGC-ISO specifications,
    namely:
    -   WCS 1.1.1
    -   ISO 19123
    -   ISO 19111
    -   ISO 19108
    -   ISO 19103

Status {#ReplacingtheOLDGCEinterfaces-Status}
======

This proposal is under construction; please help put it together. You may find the previous proposal
[Dry Run at DataAccess Story](Dry-Run-at-DataAccess-Story) informative, as well as this
[email thread](http://www.nabble.com/forum/ViewPost.jtp?post=14366010&framed=y). Anyway, the API as
well as some helper can be found under the spike directory of GeoTools trunk.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive)
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#ReplacingtheOLDGCEinterfaces-Tasks}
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


1.  Define interface based from the WCS specification
2.  Produce initial prototype for world + image
3.  Roll out the above prototype for a round of community feedback and review
4.  Port the existing coverage formats one by one, either:
    -   as a wrapper around existing GridCoverageReaders / GridCoverageWriter implementations
    -   or direct implementation of CoverageStore / CoverageSource and CoverageStore

API {#ReplacingtheOLDGCEinterfaces-API}
---

 A UML diagram capturing the actual version of the API can be found here below:\

![](attachments/37912609/117833729.png)\
  \

Relevant classes are:\

1.  <div class="table-wrap">

    **Class/Interface**\

    **Description**\

    [Driver](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/Driver.java)

    A driver adding the ability to work with a coverage format or service.\
     Classes implementing this interface basically act as factory for creating connections to
    coverage sources like files, WCS services, WMS services,  databases, etc...\
     This class also offers basic create / delete functionality (which can be  useful for file based
    coverage formats).\
     Purpose of this class is to provide basic information about a certain coverage service/format
    as well as about the parameters needed in order to connect to a source which such a
    service/format is able to work against.\
     Notice that as part as the roll of a "factory" interface this class makes available an
    isAvailable() method which should check if all the needed dependencies which can be jars as well
    as native libs or configuration files.

    [CoverageAccess](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageAccess.java)

    Represents a Physical storage of coverage data (that we have a connection to).\
     Please note that this service may be remote (or otherwise slow). You are doing IO here and
    should treat this class with respect - please do not access these methods from a display
    thread.\

    [CoverageSource](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageSource.java "CoverageSource")

    Allows read-only access to a Coverage

    [CoverageStore](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageStore.java)

    Provides read-write access to a coverage data product

    [CoverageCapabilities](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageCapabilities.java "CoverageCapabilities")\

    Describes the capabilities of this
    [CoverageSource](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageSource.java)

    [CoverageRequest](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageRequest.java)

    Captures the base elements of a request for a coverage source subclass.\
     The request can be a request for reading data, a request for writing data, etc.\
     Notice that using additional parameters and Hints a user can customize the request behavior and
    meaning.

    [CoverageReadRequest](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageReadRequest.java "CoverageReadRequest")

    Captures element of a request to read data from an underlying coverage.\

    [CoverageResponse](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageResponse.java)

    Captures the status of the response to a coverage request.\

    [RangeType](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/range/RangeType.java)

    Defines the fields (categories, measures, or values) in the range records available for each
    location in the coverage domain.

     

    \

    </div>

We still need to cope with some topics:

-   How to/Where to handle Ground Control Points and management of unrectified coverage
-   Support for a tree of coverage with real and fake nodes to better suit WCS 1.1.2
-   Harmonize with range with Record/RecordType from ISO 19103 and also look at the
    SimpleFeatureType work in geotools
-   Statistics information management
-   Overviews management
-   Metadata management should be improved. Actually it has been copied from old GCE API.

See TBD comments on [CoverageSource
javadoc](http://svn.osgeo.org/geotools/trunk/spike/coverage-api/src/main/java/org/geotools/coverage/io/CoverageSource.java).

**Javadocs** are available at <ftp://ftp.geo-solutions.it> as anonymous user, under
/incoming/javadoc/coverage-api-docs.zip

##### UML Diagrams  {#ReplacingtheOLDGCEinterfaces-UMLDiagrams}

Here below, more detailed UML class diagrams with available methods:\
\
 ![](attachments/37912609/117833730.png)\
\
\

\
 ![](attachments/37912609/117833731.png)\
\
\

![](attachments/37912609/117833732.png)\

Out of scope {#ReplacingtheOLDGCEinterfaces-Outofscope}
------------

The following extentions are possible:

-   GridServiceInfo - we will wait for experience to dictate what extra information is useful
-   GridResourceInfo - we will wait for experience to dictate what extra information is useful

Documentation Changes {#ReplacingtheOLDGCEinterfaces-DocumentationChanges}
---------------------

*list the pages effected by this proposal*

-   [Data Module](http://docs.codehaus.org/display/GEOTOOLS/Data+Module) from the [Module
    matrix](http://docs.codehaus.org/display/GEOTOOLS/Module+Matrix) page




Attachments: {#attachments .pageSectionTitle}
------------



![](images/icons/bullet_blue.gif) [coverage-api.PNG](attachments/37912609/117833729.png)
(image/png)\
 ![](images/icons/bullet_blue.gif) [details.PNG](attachments/37912609/117833735.png) (image/png)\
 ![](images/icons/bullet_blue.gif) [requests.PNG](attachments/37912609/117833733.png) (image/png)\
 ![](images/icons/bullet_blue.gif) [range-type.PNG](attachments/37912609/117833732.png) (image/png)\
 ![](images/icons/bullet_blue.gif) [requests.PNG](attachments/37912609/117833734.png) (image/png)\
 ![](images/icons/bullet_blue.gif) [requests.PNG](attachments/37912609/117833736.png) (image/png)\
 ![](images/icons/bullet_blue.gif) [details.PNG](attachments/37912609/117833730.png) (image/png)\
 ![](images/icons/bullet_blue.gif) [requests.PNG](attachments/37912609/117833731.png) (image/png)\





