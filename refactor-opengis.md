

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive)

Tracker:

<https://jira.codehaus.org/browse/GEOT-3364>\
 <http://jira.codehaus.org/browse/GEOT-3375>







-   [Description](#RefactorOpenGIS-Description)
    -   [Discussion](#RefactorOpenGIS-Discussion)
-   [Status](#RefactorOpenGIS-Status)
    -   [Tasks](#RefactorOpenGIS-Tasks)




Children:





Description {#RefactorOpenGIS-Description}
===========

GeoTools is currently using GeoAPI 2.3-M2; this proposal is to copy the contents of both geoapi and
geoapi-pending into a new gt-opengis module. The license information (in the pom.xml) is updated to
point to the OGC license terms.

Please see the **zip** attached to the above JIRA issue for details; this proposal is needed to
allow [XPath NamespaceSupport](XPath-NamespaceSupport) to proceed efficiently.

IMPORTANT: This does not represent any API change

Discussion {#RefactorOpenGIS-Discussion}
----------

The JIRA issue GEOT-3364 above considered two alternatives:

-   ![(tick)](images/icons/emoticons/check.png) Copy over both geoapi and geoapi-pending; this
    represents bowing out of the GeoAPI project.
-   ![(error)](images/icons/emoticons/error.png) Copy over just the contents of the 2.3-M2
    geoapi-pending. These represent unofficial interfaces that we are not going to have the
    political will to push through the geoapi process. Leaving the door open to further involvement
    with GeoAPI; and maintaining support of the official GeoAPI "opengis" packages.

Related discussion:

-   ![(error)](images/icons/emoticons/error.png) Combine with gt-api module; this was rejected as
    gt-api depends on coverage interfaces defined by gt-coverage (thus needing gt-referencing and
    gt-metadata)
-   ![(error)](images/icons/emoticons/error.png) Moving the interfaces into the module they are
    associated with; such as the coverage interfaces with gt-coverage. This was prevented due to
    dependencies between referencing and coverage interfaces.
-   ![(error)](images/icons/emoticons/error.png) Combining the GeoAPI interfaces with the "utility"
    classes from gt-metadata resulting in a single jar for integration and interfaces. A separation
    of concerns was requested - and a clear module for opengis interfaces.
-   ![(error)](images/icons/emoticons/error.png) Moving the gt-opengis package into our "ogc"
    packages to match the organisation responsible. This is good match as the contents of this
    directory all represent material under the OGC banner and license. This was rejected as it hid
    core interfaces and abstraction out of sight.

Status {#RefactorOpenGIS-Status}
======

This proposal has been updated in response to email discussion and is ready for voting:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +0
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +0
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +1

Tasks {#RefactorOpenGIS-Tasks}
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


1.  JG: Review and apply associated patch (ie creating a new gt-geoapi module; and changing the
    pom.xml dependencies).
    -   ![(error)](images/icons/emoticons/error.png) Patch was based on geoapi-2.3-M2; we need to
        use 2.3-M1
    -   ![(tick)](images/icons/emoticons/check.png) Reproduce patch from 2.3-M1
    -   ![(tick)](images/icons/emoticons/check.png) Updated headers and include OGC license

2.  ![(error)](images/icons/emoticons/error.png) Look into combining with gt-api so we have a single
    module of interfaces
    -   Use of ReferencedEnvelope depends on the CRS utility class preventing this

3.  Remove "deprecations" that were notes of future geoapi plans
    -   <http://jira.codehaus.org/browse/GEOT-3375>




