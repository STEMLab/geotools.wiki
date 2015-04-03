
WFS DataStore Design {#WFSGMLDataStore-WFSDataStoreDesign}
====================


Prepared by:

David Zwiers, Refractions Research


Introduction {#WFSGMLDataStore-Introduction}
------------

For the upcoming uDig project we intend to create a WFS DataStore following the GeoTools DataStore
API. This document outlines an overview of the design for the proposed DataStore, as well as
documenting the effects this will have on other GeoTools modules.

Module Overview {#WFSGMLDataStore-ModuleOverview}
---------------

Currently GML is parsed using the GMLDataSource. It is my understanding that this is to be phased
out. As such I intend to create a new module with a set of GML parsers, GML Writers, a GMLDataStore
and a WFSDataStore. An overview of the module interactions can be seen in the following diagram:\
 ![](attachments/2960/101.gif)

As can be seen in the preceding diagram, the GMLDataStore and WFSDataStore both use the GML parsers
and writers. We can also see that there is not a functional dependence between the parsers and
writers, or the GMLDataStore and the WFSDataStore.

### Schedule {#WFSGMLDataStore-Schedule}

GMLDataStore for Milestone 1 / Geotools 2.0 rc1\
 WFSDataStore for Milestone 2 / Geotools 2.1 branch

### GML Parser {#WFSGMLDataStore-GMLParser}

For the use of GML Datastore and WFS Datastore our parser is required to handle the following:

-   Feature
-   Geometry
-   Filter

To further handle the needs of a WFS DataStore our parser will be extended to handle:

-   FeatureType

Our parser can be extended with additional GML 2.1 constructs as required.

Other non-functional development goals for this module include:

-   Scaleable
-   Streamable

### Parser Class Diagram {#WFSGMLDataStore-ParserClassDiagram}

At this time we envision the GMLParser module to resemble the class structure depicted in the
following Figure.\
 ![](attachments/2960/100.gif)

GML Writer {#WFSGMLDataStore-GMLWriter}
----------

Although a complete GML Writer is not required, our parser should as a minimum print the following
GML 2.1 constructs:

-   Feature
-   Geometry
-   Filter

The GeoServer project will require this library provide:

-   FeatureType

Other non-functional development goals for this module include:

-   Scaleable
-   Streamable

### Writer Class Diagram {#WFSGMLDataStore-WriterClassDiagram}

At this time we envision the GMLWriter module to resemble the class structure depicted in the
following Figure.\
 ![](attachments/2960/102.gif)

GMLDataStore {#WFSGMLDataStore-GMLDataStore}
------------

The GMLDataStore is intended to provide access to GML parser/writer in a convenient way. For the
most part, the GMLDataStore will be a wrapper for the GML parsers and writers. The GMLDataStore is
intended to be OGC GML 2.1 compliant.

GMLDataStore functional requirements:

-   GML 2.1 Compliant
-   Reads/Writes from a URL
-   Parses/Writes results made available via GMLFeatureReader/GMLFeatureWriter

### GMLDataStore Class Diagram {#WFSGMLDataStore-GMLDataStoreClassDiagram}

At this time we envision the GMLDataStore module to resemble the class structure depicted in the
following Figure.\
 ![](attachments/2960/103.gif)

WFSDataStore {#WFSGMLDataStore-WFSDataStore}
------------

The WFSDataStore is a new module indented to communicate with OGC compliant WFS servers. This module
will make extensive use of the GML parsers, and will implement the DataSource API.\
 WFSDataStore functional requirements:

-   WFS 1.0.0, GML 2.1 Compliant
-   Reads and Writes to a WFS
-   Parses and Writes WFS Requests
    -   GetCapabilities
    -   DescribeFeatureType
    -   GetFeature
    -   LockFeature
    -   Transaction

### WFSDataStore non-functional requirements: {#WFSGMLDataStore-WFSDataStorenon-functionalrequirements:}

-   Scaleable
-   Streamable
-   Self-initializing

### WFSDataStore Class Diagram {#WFSGMLDataStore-WFSDataStoreClassDiagram}

At this time we envision the WFSDataStore module to resemble the class structure depicted in the
following Figure.\
 ![](attachments/2960/104.gif)




Attachments: {#attachments .pageSectionTitle}
------------



![](images/icons/bullet_blue.gif) [WFS-Design.doc](attachments/2960/98.doc) (application/msword)\
 ![](images/icons/bullet_blue.gif) [parser.gif](attachments/2960/99.gif) (image/gif)\
 ![](images/icons/bullet_blue.gif) [image004.gif](attachments/2960/100.gif) (image/gif)\
 ![](images/icons/bullet_blue.gif) [image002.gif](attachments/2960/101.gif) (image/gif)\
 ![](images/icons/bullet_blue.gif) [image006.gif](attachments/2960/102.gif) (image/gif)\
 ![](images/icons/bullet_blue.gif) [image008.gif](attachments/2960/103.gif) (image/gif)\
 ![](images/icons/bullet_blue.gif) [image010.gif](attachments/2960/104.gif) (image/gif)\





