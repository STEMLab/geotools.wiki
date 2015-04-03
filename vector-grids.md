

Motivation:

*Provide for easy creation of vector grids*

Contact:

mbedward

Tracker:

<http://jira.codehaus.org/browse/GEOT-3523>

Tagline:

Promote gt-grid module to supported


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#Vectorgrids-Description)
-   [Status](#Vectorgrids-Status)
    -   [Tasks](#Vectorgrids-Tasks)
    -   [API Changes](#Vectorgrids-APIChanges)
        -   [BEFORE](#Vectorgrids-BEFORE)
        -   [AFTER](#Vectorgrids-AFTER)
    -   [Documentation Changes](#Vectorgrids-DocumentationChanges)






Description {#Vectorgrids-Description}
===========

The unsupported gt-grid module contains classes to create vector grids (aka lattices) as described
in the user guide page (now [here](http://docs.geotools.org/latest/userguide/extension/grid.html)).
The module has good test coverage (92% line, 75% branch), passes a findbugs check and has been used
for some time in GeoServer and elsewhere.

It is proposed to promote the module to extension and for the module maintainer to be mbedward.

Status {#Vectorgrids-Status}
======

Voting has started:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1 (jody is assuming this based on email)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +0
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1 (nice work)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#Vectorgrids-Tasks}
-----

Move gt-grid module to extension.

API Changes {#Vectorgrids-APIChanges}
-----------

### BEFORE {#Vectorgrids-BEFORE}

### AFTER {#Vectorgrids-AFTER}

Documentation Changes {#Vectorgrids-DocumentationChanges}
---------------------

None. [A page](http://docs.geotools.org/latest/userguide/extension/grid.html) describing the module
and giving use examples has been in the user guide for some time.

 




