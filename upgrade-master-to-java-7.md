* Contact: [Jody Garnett](https://github.com/jodygarnett)

* Tracker: <https://osgeo-org.atlassian.net/browse/GEOT-4762>

* Tagline: upgrade master to java 7


## Description

It is time to upgrade to Java 7 (since Java 6 is no longer receiving security updates).

## Status 

This proposal is under construction.

Voting has not started yet:

-   [Andrea Aime](https://github.com/aaime) +1
-   [Ben Caradoc-Davies](https://github.com/bencaradocdavies) +1
-   [Christian Mueller](https://github.com/mcrmcr) +1
-   [Ian Turton](https://github.com/ianturton)
-   [Justin Deoliveira](https://github.com/jdeolive) +1
-   [Jody Garnett](https://github.com/jodygarnett) +1
-   [Simone Giannecchini](https://github.com/simboss)

## Tasks 

1.  **jody:** Upgrade the user guide [build
    instructions](http://docs.geotools.org/latest/userguide/build/install/index.html)
2.  Fix Java 7 Build issues
    1.  **justin:** [GEOT-4761 - Create Spatialite DataStore with Java
        7](https://osgeo-org.atlassian.net/browse/GEOT-4761)
    2.  volunteer: Rendering failure reported against Open JDK 7 (works with Oracle JDK 7 )

3.  **justin**: Setup linux build box with:
    1.  master building against OpenJDK 7
    2.  :white_check_mark: stable and
        maintenance using Oracle Java 6

4.  **aaime**: Upgrade windows build box
    1.  master building against with Oracle JDK 7
    2.  :white_check_mark: stable and
        maintenance using Oracle Java 6

## Documentation Changes

*list the pages effected by this proposal*

-   [Install Build Tools](http://docs.geotools.org/latest/userguide/build/install/index.html) 




