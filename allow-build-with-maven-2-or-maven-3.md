

Contact:

[Cliff Broadbent](http://docs.codehaus.org/display/~djseverin)

Tracker:

[GEOT-3615](http://jira.codehaus.org/browse/GEOT-3615)

Tagline:







-   [Description](#AllowbuildwithMaven2orMaven3-Description)
-   [Status](#AllowbuildwithMaven2orMaven3-Status)
-   [Tasks](#AllowbuildwithMaven2orMaven3-Tasks)




Children:





Description {#AllowbuildwithMaven2orMaven3-Description}
===========

We increasingly have trouble with people downloading Maven 3 (as it is the latest and has been out a
while) and failing to build GeoTools. Maven 3 is also built into the latest round of IDEs (NetBeans
and Eclipse) and cannot be avoided much longer.

Finally Maven 3 is supposed to be faster allowing the build box to consume less resources.

I propose that the build script be updated to support both Maven 2 and 3.

Status {#AllowbuildwithMaven2orMaven3-Status}
======

Voting has started, the activity has been scheduled after the change to Java 6:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime): +0
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies): +1
-   [Christian Mueller](https://github.com/mcrmcr): +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton): +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive): +1
-   [Jody Garnett](https://github.com/jodygarnett): +1
-   [Simone Giannecchini](https://github.com/simboss): +0

Tasks {#AllowbuildwithMaven2orMaven3-Tasks}
=====


 

no progress

:white_check_mark:

done

:no_entry:

impeded

:warning:

lack mandate/funds/time

:negative_squared_cross_mark:

volunteer needed


1.  :white_check_mark: AA - Write patch to allow build using Maven 2 and 3
    and submit via Jira;
    -   :white_check_mark: CB: Review patch
    -   :white_check_mark: BD: Review and update patch
    -   :white_check_mark: JG: Applied patch to trunk - see
        [GEOT-3615](http://jira.codehaus.org/browse/GEOT-3615)

2.  :white_check_mark: Update the developers guide:
    -   Install (Mostly update links and examples)
    -   Maven
    -   Review [How do you deal with maven-3 timestamped snapshots
        efficiently?](http://stackoverflow.com/questions/4275466/how-do-you-deal-with-maven-3-timestamped-snapshots-efficiently)

3.  :white_check_mark: Update the User Guide
    -   Quickstart maven instructions

4.  JD: Update the build box environment to make Maven 3 targets possible (optional as works with 2
    and 3)
    -   Install maven 3 on the build box, update the trunk build targets to use Maven 3 environment
    -   Apply the patch when ready

5.  JG: Release 8.0-M1 to test "How to cut a release" still works with Maven 3
    -   How to cut a Release




