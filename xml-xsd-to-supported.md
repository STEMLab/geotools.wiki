

Motivation:

Supporting the new xml parser

Contact:

[Justin Deoliveira](https://github.com/jdeolive)

Tracker:

<https://osgeo-org.atlassian.net/browse/GEOT-XXXX>
Tagline:


This page represents the **current** plan; for discussion please check the tracker link above.

Description 
-----------

Moving the new xml parser from unsupported to supported. All the xml modules meet the following
criteria for supported modules:


:white_check_mark: Visibility

Used extensively as part of wfs 1.1 support for GeoServer

:white_check_mark: IP Check

:white_check_mark: Test Coverage

:white_check_mark: User Documentation

[GEOTDOC:05 XML Parsing and
Encoding](/pages/createpage.action?spaceKey=GEOTOOLS&title=XML+Parsing+and+Encoding&linkCreation=true&fromPageId=3867207)


The proposal involves finding a home in supported space for the following unsupported modules. The
proposed moves are:

-   unsupported/xml-xsd ==\> library/xml \*\*
-   unsupported/xml-gml2 ==\> extension/xml/gml2
-   unsupported/xml-gml3 ==\> extension/xml/gml3
-   unsupported/xml-sld ==\> extension/xml/sld
-   unsupported/xml-filter ==\> extension/xml/filter

\*\* Involves lumping in xml-xsd with the current xml module

#### Status 

This proposal is under construction.

Voting has not started yet:

-   [Andrea Aime](https://github.com/aaime)
-   [Ian Turton](https://github.com/ianturton)
-   [Justin Deoliveira](https://github.com/jdeolive)
-   [Jody Garnett](https://github.com/jodygarnett)
-   [Martin Desruisseaux](https://github.com/desruisseaux)
-   [Simone Giannecchini](https://github.com/simboss)


Tasks 
-----

The

API Changes 
-----------

No api changes

Documentation Changes 
---------------------

No documentation changes




