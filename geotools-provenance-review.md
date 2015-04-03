
This page gathers up the provenance review performed from 2006-2008 on the geotools library.


-   [Summary](#GeoToolsProvenanceReview-Summary)
-   [Provenance Review](#GeoToolsProvenanceReview-ProvenanceReview)
    -   [Developers Guide](#GeoToolsProvenanceReview-DevelopersGuide)
    -   [Users Guide](#GeoToolsProvenanceReview-UsersGuide)
    -   [Source Code](#GeoToolsProvenanceReview-SourceCode)
        -   [Library modules](#GeoToolsProvenanceReview-Librarymodules)
        -   [Plugin modules](#GeoToolsProvenanceReview-Pluginmodules)
        -   [Extension modules](#GeoToolsProvenanceReview-Extensionmodules)
        -   [Demo modules](#GeoToolsProvenanceReview-Demomodules)
        -   [Unsupported modules](#GeoToolsProvenanceReview-Unsupportedmodules)
        -   [Build Tools](#GeoToolsProvenanceReview-BuildTools)
        -   [Spike](#GeoToolsProvenanceReview-Spike)
-   [Known Issues](#GeoToolsProvenanceReview-KnownIssues)
-   [Actions Taken](#GeoToolsProvenanceReview-ActionsTaken)
    -   [Turning Off Downloads](#GeoToolsProvenanceReview-TurningOffDownloads)
    -   [Contact EPSG Providers](#GeoToolsProvenanceReview-ContactEPSGProviders)
    -   [Multi License code](#GeoToolsProvenanceReview-MultiLicensecode)


This work was undertaken as an OSGeo incubation requirement.

Summary {#GeoToolsProvenanceReview-Summary}
=======

-   We removed ArcSDE and Oracle support from the library due to difficulties distribution the jars
    on which this functionality depended. In addition we shut off prior downloads of the library
    that contained this work. This functionality was restored after "stub jars" were created by hand
    (these jars are non functional; operating similar to a **C** header file allowing code to be
    compiled but not executed).
-   Frank has helped address the concern of EPSG derrived data products, and we have had discussion
    on the integration of public domain code with our LGPL license requirements.
-   All headers in the library were assigned to the "GeoTools PMC" - an entity with no legal
    existence. We arranged to transfer copyright to the OSGeo foundation.
-   Remaining issues can be found in our issue tracker under [GeoTools License
    Issues](http://jira.codehaus.org/browse/GEOT/component/13395). The majority of these [known
    issues](GeoTools-Provenance-Review) concern checking where test case data
    originated from.

Provenance Review {#GeoToolsProvenanceReview-ProvenanceReview}
=================

Developers Guide {#GeoToolsProvenanceReview-DevelopersGuide}
----------------

-   [5.1.1 Coding Conventions](http://docs.codehaus.org/display/GEOT/5.1.1+Coding+Conventions)

Users Guide {#GeoToolsProvenanceReview-UsersGuide}
-----------

-   [User Guide](http://docs.geotools.org/latest/userguide/index.html)

Source Code {#GeoToolsProvenanceReview-SourceCode}
-----------

[The review
process](http://docs.codehaus.org/display/GEOT/Supporting+your+module#Supportingyourmodule-Supportingyourmodule-review)
has being integrated into the community development practice, as a step in making modules supported.
A review.apt file (in Apache's Almost Plain Text format) now is provided for each module and is
considered part of the source code. Initial review was completed by Jody Garnett August 7th, 2006.
Adrian Custer has lead the a second review in July, 2008.

<http://maven.geotools.fr/reports/>

For each module you can locate a report - for example:

-   <http://maven.geotools.fr/reports/modules/library/api/review.html>

Modules are considered CLEAN if the origin of all files was confirmed as our own work or
appropriated under a suitable license so there were no outstanding issues blocking distribution
under the LGPL. All source code files were examined for their headers and mixed headers or conflicts
in copyright were flagged. All data files or other files (such as icon images) were assessed to
establish our right to redistribute them if they were not our own files. These reports include links
to Jira issues raised during the review.

The following issues apply to all modules:

-   <http://jira.codehaus.org/browse/GEOT-1907>

See further below for the status of the various JIRA tasks which have been filed. Several of them
have already been closed.

### Library modules {#GeoToolsProvenanceReview-Librarymodules}

-   [API](http://maven.geotools.fr/reports/modules/library/api/review.html).
-   [Coverage](http://maven.geotools.fr/reports/modules/library/coverage/review.html).
    [GEOT-1874](http://jira.codehaus.org/browse/GEOT-1874)
-   [CQL](http://maven.geotools.fr/reports/modules/library/cql/review.html).
-   [Data](http://maven.geotools.fr/reports/modules/library/data/review.html).
-   [JDBC](http://maven.geotools.fr/reports/modules/library/jdbc/review.html).
-   [Legacy](http://maven.geotools.fr/reports/modules/library/legacy/review.html).
-   [Main](http://maven.geotools.fr/reports/modules/library/main/review.html).
    [GEOT-1881](http://jira.codehaus.org/browse/GEOT-1881)
-   [Metadata](http://maven.geotools.fr/reports/modules/library/metadata/review.html).
    [GEOT-1875](http://jira.codehaus.org/browse/GEOT-1875)
-   [Referencing](http://maven.geotools.fr/reports/modules/library/referencing/review.html).
-   [Render](http://maven.geotools.fr/reports/modules/library/render/review.html).
    [GEOT-1876](http://jira.codehaus.org/browse/GEOT-1876)
-   [Sample-data](http://maven.geotools.fr/reports/modules/library/sample-data/review.html).
    [GEOT-1898](http://jira.codehaus.org/browse/GEOT-1898)
-   [XML](http://maven.geotools.fr/reports/modules/library/xml/review.html).
    [GEOT-1877](http://jira.codehaus.org/browse/GEOT-1877)

### Plugin modules {#GeoToolsProvenanceReview-Pluginmodules}

-   [Arcgrid](http://maven.geotools.fr/reports/modules/plugin/arcgrid/review.html).
-   [Arcsde](http://maven.geotools.fr/reports/modules/plugin/arcsde/review.html).
    [GEOT-939](http://jira.codehaus.org/browse/GEOT-939)
    [GEOT-1878](http://jira.codehaus.org/browse/GEOT-1878)
-   [Db2](http://maven.geotools.fr/reports/modules/plugin/db2/review.html).
    [GEOT-1880](http://jira.codehaus.org/browse/GEOT-1880)
    [GEOT-1879](http://jira.codehaus.org/browse/GEOT-1879)
-   [Epsg-access](http://maven.geotools.fr/reports/modules/plugin/epsg-access/review.html).
-   [Epsg-extension](http://maven.geotools.fr/reports/modules/plugin/epsg-extension/review.html).
    [GEOT-1882](http://jira.codehaus.org/browse/GEOT-1882)
-   [Epsg-hsql](http://maven.geotools.fr/reports/modules/plugin/epsg-hsql/review.html).
-   [Epsg-postgresql](http://maven.geotools.fr/reports/modules/plugin/epsg-postgresql/review.html).
-   [Epsg-wkt](http://maven.geotools.fr/reports/modules/plugin/epsg-wkt/review.html).
    [GEOT-1883](http://jira.codehaus.org/browse/GEOT-1883)
-   [Geotiff](http://maven.geotools.fr/reports/modules/plugin/geotiff/review.html).
    [GEOT-1908](http://jira.codehaus.org/browse/GEOT-1908)
-   [Gtopo30](http://maven.geotools.fr/reports/modules/plugin/gtopo30/review.html).
-   [Image](http://maven.geotools.fr/reports/modules/plugin/image/review.html).
    [GEOT-1886](http://jira.codehaus.org/browse/GEOT-1886)
-   [Imagemosaic](http://maven.geotools.fr/reports/modules/plugin/imagemosaic/review.html). - test
    data origins unknown
-   [Imagepyramid](http://maven.geotools.fr/reports/modules/plugin/imagepyramid/review.html).
    [GEOT-1887](http://jira.codehaus.org/browse/GEOT-1887)
-   [Property](http://maven.geotools.fr/reports/modules/plugin/property/review.html).
-   [Postgis](http://maven.geotools.fr/reports/modules/plugin/postgis/review.html).
-   [Referencing3D](http://maven.geotools.fr/reports/modules/plugin/referencing3D/review.html).
-   [Shapefile](http://maven.geotools.fr/reports/modules/plugin/shapefile/review.html).
    [GEOT-1889](http://jira.codehaus.org/browse/GEOT-1889)
    [GEOT-1888](http://jira.codehaus.org/browse/GEOT-1888)
-   [WFS](http://maven.geotools.fr/reports/modules/plugin/wfs/review.html).
    [GEOT-1890](http://jira.codehaus.org/browse/GEOT-1890)
-   [WMS](http://maven.geotools.fr/reports/modules/plugin/wms/review.html).
    [GEOT-1891](http://jira.codehaus.org/browse/GEOT-1891)

### Extension modules {#GeoToolsProvenanceReview-Extensionmodules}

These modules are built on top of the geotools library and add additional analysis and functionality
around the abstractions captured by the core library.

-   [Brewer](http://maven.geotools.fr/reports/modules/extension/brewer/review.html). mixed license
-   [Graph](http://maven.geotools.fr/reports/modules/extension/graph/review.html).
    [GEOT-1892](http://jira.codehaus.org/browse/GEOT-1892)
-   [Openoffice](http://maven.geotools.fr/reports/modules/extension/openoffice/review.html).
-   [Shapefile-renderer](http://maven.geotools.fr/reports/modules/extension/shapefile-renderer/review.html).
    [GEOT-1893](http://jira.codehaus.org/browse/GEOT-1893)
-   [Validation](http://maven.geotools.fr/reports/modules/extension/validation/review.html).
    [GEOT-1894](http://jira.codehaus.org/browse/GEOT-1894)
-   [Widgets-swing](http://maven.geotools.fr/reports/modules/extension/widgets-swing/review.html).
-   XSD (review pending) [GEOT-1910](http://jira.codehaus.org/browse/GEOT-1910)

### Demo modules {#GeoToolsProvenanceReview-Demomodules}

These files are used as teaching aids. We are considering releasing them as public domain to
aliviate any initial adotpion concerns. They are all available under a public domain license.

-   Coverage-use (review pending)
-   Example (review pending)
-   [Introduction demo](http://maven.geotools.fr/reports/demo/introduction/review.html).
-   [LibraryJTS demo](http://maven.geotools.fr/reports/demo/libraryJTS/review.html).
-   Mappane-user (review pending)
-   Referencing (review pending)
-   [SVG support demo](http://maven.geotools.fr/reports/demo/svgsupport/review.html).
-   XML-po (review pending)

### Unsupported modules {#GeoToolsProvenanceReview-Unsupportedmodules}

These extensions and plug-ins work with the GeoTools library, but do not yet meet their QA and
Provenance Review checks. While this is mostly to prevent duplication of development effort, the
unsupported modules that have completed a provenance review can be distributed for feedback.

-   [Caching](http://maven.geotools.fr/reports/modules/unsupported/caching/review.html).
-   [Community-schemas](http://maven.geotools.fr/reports/modules/unsupported/community-schemas/review.html).
    [GEOT-1902](http://jira.codehaus.org/browse/GEOT-1902)
-   [Coverageio](http://maven.geotools.fr/reports/modules/unsupported/coverageio/review.html).
-   [Coverageio-hdf](http://maven.geotools.fr/reports/modules/unsupported/coverageio-hdf/review.html).
-   [Coverageio-netcdf](http://maven.geotools.fr/reports/modules/unsupported/coverageio-netcdf/review.html).
-   [Coveragetools](http://maven.geotools.fr/reports/modules/unsupported/coveragetools/review.html).
-   [Directory](http://maven.geotools.fr/reports/modules/unsupported/directory/review.html).
-   [ECW](http://maven.geotools.fr/reports/modules/unsupported/ecw/review.html).
-   [Epsg-oracle](http://maven.geotools.fr/reports/modules/unsupported/epsg-oracle/review.html).
-   [Example](http://maven.geotools.fr/reports/modules/unsupported/example/review.html).
-   [Geomedia](http://maven.geotools.fr/reports/modules/unsupported/geomedia/review.html).
-   [Geometry](http://maven.geotools.fr/reports/modules/unsupported/geometry/review.html).
    [GEOT-1895](http://jira.codehaus.org/browse/GEOT-1895)
-   [Geometryless](http://maven.geotools.fr/reports/modules/unsupported/geometryless/review.html).
-   [GML](http://maven.geotools.fr/reports/modules/unsupported/gml/review.html).
-   [GML3](http://maven.geotools.fr/reports/modules/unsupported/gml3/review.html).
-   [GO](http://maven.geotools.fr/reports/modules/unsupported/go/review.html).
-   [GPX](http://maven.geotools.fr/reports/modules/unsupported/gpx/review.html).
-   H2 (review pending) [GEOT-1911](http://jira.codehaus.org/browse/GEOT-1911)
-   [HSQL](http://maven.geotools.fr/reports/modules/unsupported/hsql/review.html).
    [GEOT-1903](http://jira.codehaus.org/browse/GEOT-1903)
-   [Imageio-ext-gdal](http://maven.geotools.fr/reports/modules/unsupported/imageio-ext-gdal/review.html).
    [GEOT-1906](http://jira.codehaus.org/browse/GEOT-1906)
-   Imagemosaic-jdbc (review pending) [GEOT-1912](http://jira.codehaus.org/browse/GEOT-1912)
-   [JTS wrapper](http://maven.geotools.fr/reports/modules/unsupported/jts-wrapper/review.html).
    [GEOT-1899](http://jira.codehaus.org/browse/GEOT-1899)
-   [Mappane](http://maven.geotools.fr/reports/modules/unsupported/mappane/review.html).
    [GEOT-1904](http://jira.codehaus.org/browse/GEOT-1904)
-   [Mif](http://maven.geotools.fr/reports/modules/unsupported/mif/review.html).
-   [MrSid](http://maven.geotools.fr/reports/modules/unsupported/mrsid/review.html).
-   [MYSQL](http://maven.geotools.fr/reports/modules/unsupported/mysql/review.html).
-   Notifying-collections (review pending) GEOT-1913http://jira.codehaus.org/browse/GEOT-1913
-   [OGC](http://maven.geotools.fr/reports/modules/unsupported/ogc/review.html).
-   [OGR](http://maven.geotools.fr/reports/modules/unsupported/ogr/review.html).
-   [Oracle-spatial](http://maven.geotools.fr/reports/modules/unsupported/oracle-spatial/review.html).
    [GEOT-1905](http://jira.codehaus.org/browse/GEOT-1905)
-   [Postgis-versioned](http://maven.geotools.fr/reports/modules/unsupported/postgis-versioned/review.html).
-   Process (review pending) [GEOT-1914](http://jira.codehaus.org/browse/GEOT-1914)
-   [Repositiory](http://maven.geotools.fr/reports/modules/unsupported/repository/review.html).
-   SQL-datastore (review pending) [GEOT-1915](http://jira.codehaus.org/browse/GEOT-1915).
-   [Temopral](http://maven.geotools.fr/reports/modules/unsupported/temporal/review.html).
-   [Tiger](http://maven.geotools.fr/reports/modules/unsupported/tiger/review.html).
-   [Tile](http://maven.geotools.fr/reports/modules/unsupported/tile/review.html).
-   [VPF](http://maven.geotools.fr/reports/modules/unsupported/vpf/review.html).
    [GEOT-1900](http://jira.codehaus.org/browse/GEOT-1900)
-   [Widgets-swing-pending](http://maven.geotools.fr/reports/modules/unsupported/widgets-swing-pending/review.html).
-   [WPS](http://maven.geotools.fr/reports/modules/unsupported/wps/review.html).
-   [XML-gpx](http://maven.geotools.fr/reports/modules/unsupported/xml-gpx/review.html).

### Build Tools {#GeoToolsProvenanceReview-BuildTools}

These are internal to the library and not distributed.

-   <http://maven.geotools.fr/reports/build/scm/review.html>
-   <http://maven.geotools.fr/reports/build/dummy/review.html>
-   <http://maven.geotools.fr/reports/build/dummy/jaxb/review.html>
-   <http://maven.geotools.fr/reports/build/maven/rmic/review.html>
-   <http://maven.geotools.fr/reports/build/maven/unopkg/review.html>
-   <http://maven.geotools.fr/reports/build/maven/javadoc/review.html>
-   <http://maven.geotools.fr/reports/build/maven/jar-collector/review.html>
-   <http://maven.geotools.fr/reports/build/maven/jjtree-javacc/review.html>

### Spike {#GeoToolsProvenanceReview-Spike}

Experiments and Summer of Code projects sometimes take place in an experimental spike directory.

We are not intersted in distributing this code; but we have found a couple issues anyways:

-   <http://jira.codehaus.org/browse/GEOT-1897>

Known Issues {#GeoToolsProvenanceReview-KnownIssues}
============

The main issue tracking the rest is: [JIRA GEOT-1873](http://jira.codehaus.org/browse/GEOT-1873),
these are all shown below.

All issues should have been filed under the [admin
component](http://jira.codehaus.org/secure/IssueNavigator.jspa?reset=true&&pid=10270&component=10520).

Actions Taken {#GeoToolsProvenanceReview-ActionsTaken}
=============

The following actions have been taken in response to issues raised during the incubation process.

Turning Off Downloads {#GeoToolsProvenanceReview-TurningOffDownloads}
---------------------

After a public email on the GeoServer list, we have chosen to turn off historical downloads of the
geotools platform, and produced a new download that does not contain ArcSDE support.

We may choose to turn historical downloads on again, or issue a patch for each stable branch,
depending on community needs and involvement.

Contact EPSG Providers {#GeoToolsProvenanceReview-ContactEPSGProviders}
----------------------

Frank was kind enough to contact the providers of the EPSG dataset and inform them of our
difficulties in delivering the content verbatium for databases such as HSQL.

Multi License code {#GeoToolsProvenanceReview-MultiLicensecode}
------------------

Some code has been donated to the the project under a range of conditions, we have chosen to include
the appropriate information in a series of LICENSE.TXT files included with each binary.

We will review these files to discuss any specific needs that must be addressed in client
application code, or included documentation:

-   The User Guide will credit each license
-   The User Guide will be packaged and included with each release




