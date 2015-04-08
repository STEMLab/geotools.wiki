

Motivation:

User confusion about what unsupported means

Contact:

mbedward

Tracker:

<http://jira.codehaus.org/browse/GEOT-XXXX>
Tagline:

split up unsupported


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#Splitupunsupportedmodules-Description)
-   [Status](#Splitupunsupportedmodules-Status)
    -   [Tasks](#Splitupunsupportedmodules-Tasks)




Children:





Description {#Splitupunsupportedmodules-Description}
===========

Back in March there was a discussion on the developers' list about splitting up the unsupported
modules into new categories: incubator (active development); dormant (keep for a while); legacy (to
be removed).

Now that we have a [proposal to publish GeoTools modules to Maven
Central](http://docs.codehaus.org/display/GEOTOOLS/Publish+to+Maven+Central+Repository), Ben has
pointed out that there will be a problem with experimental unsupported modules that have
dependencies not hosted in Maven Central. This seems like another good reason to split it up.

**Incubator (active development)**

-   app-schema
-   caching
-   coverage-experiment
-   coveragetools
-   directory
-   epsg-h2
-   idl-process
-   jai-tools
-   jdbc-ng
-   matfile5
-   ogr
-   process
-   swing
-   wfs

**Dormant (keep for the moment)**

-   edigeo
-   epsg-oracle
-   geometry
-   geometryless
-   gpx2
-   jts-wrapper
-   mysql (on 2.6.x)
-   oracle-spatial (on 2.6.x)
-   postgis (2.6.x)
-   postgis-versioned (on 2.6.x)
-   shapefile-renderer
-   sql-datastore
-   wps

**Legacy (to be removed)**

-   coverageio
-   coverageio-netcdf
-   example
-   mysql (on trunk)
-   oracle-spatial (on trunk)
-   postgis (on trunk)
-   postgis-versioned (on trunk)
-   vpf
-   widgets-swing
-   widgets-swing-pending

Status {#Splitupunsupportedmodules-Status}
======

This proposal is under construction.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies)
-   [Christian Mueller](https://github.com/mcrmcr)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](https://github.com/jodygarnett) (current OSGeo representative)
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward)
-   [Simone Giannecchini](https://github.com/simboss)

Tasks {#Splitupunsupportedmodules-Tasks}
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


1.  Review the categories and the modules under them
2.  Create the new structure in trunk
3.  Edit POMs




