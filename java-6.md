

Contact:

[Andrea Aime](http://docs.codehaus.org/display/~aaime)

Tracker:

<http://jira.codehaus.org/browse/GEOT-3654>

Tagline:

I can haz 6?







-   [Description](#Java6-Description)
-   [Status](#Java6-Status)
-   [Tasks](#Java6-Tasks)
    -   [Java 5 Volunteers](#Java6-Java5Volunteers)
-   [Community Feedback](#Java6-CommunityFeedback)




Children:





Description {#Java6-Description}
===========

Java 5 has gone past it's used by date and is no longer easily available for the developer\
 community to work with. While we have had a large portion of our user community "stuck" with Java 5
in the past (in order to maintain enterprise edition applications) it is now time to move on.

This proposal is for:

-   updating **trunk** to use Java 6 immediately
-   make the life of trunk short (6 months at most)

This combination allows us to check out Java 6 issues early; while reducing the length of time we
must back port bug fixes. Note this overhead is greater than normal due to the requirement to have
two separate environments.

Status {#Java6-Status}
======

Voting is underway:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime): +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies): +1
-   [Christian Mueller](https://github.com/mcrmcr): +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive): +1
-   [Jody Garnett](https://github.com/jodygarnett) +1
-   [Simone Giannecchini](https://github.com/simboss) +0

Tasks {#Java6-Tasks}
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


1.  :white_check_mark: aa: check build in Java 6 an apply eventual patches
    -   :white_check_mark: Update pom to indicate 1.6 as a compiler setting
    -   :white_check_mark: Exemplars used for image comparison tests will
        have to be updated
    -   :white_check_mark: the tests were also modified to allow for
        differences in font metrics

2.  :white_check_mark: jd: Update hudson configuration
    -   :white_check_mark: commit change to pom.xml

3.  Update developers guide build instructions
    -   mcr: <http://docs.geotools.org/latest/developer/guide/building/java.html>
    -   mcr: <http://docs.geotools.org/latest/developer/guide/building/install/install.html>
    -   mcr: <http://docs.geotools.org/latest/developer/guide/building/install/jdk.html>
    -   jg: check the instructions (setting up a fresh machine)

4.  Update user guide
    -   :white_check_mark: Quickstart tutorial already advises use of
        latest JDK

Java 5 Volunteers {#Java6-Java5Volunteers}
-----------------

The GeoTools 2.7 has the option to grow into a "long term" support target (as was the case with
GeoTools 2.2).

This is of course dependent on downstream projects continuing to require Java 5 support for their
customers; and in turn receiving funding to make additional stable releases.

If this has happened to your project please join the development list and volunteer;\
 to make an additional release. The release process is well documented and we can help set you up
with credentials for both maven and source forge.

Community Feedback {#Java6-CommunityFeedback}
==================

Developer Community feedback:

-   GeoTools:
    -   <http://www.micropoll.com/a/MicroPollData?id=423595&mode=html>\
         ![](download/temp/chart6550710443069789451.png)
-   GeoServer
    -   <http://www.micropoll.com/a/MicroPollData?id=423614&mode=html>\
         ![](download/temp/chart931893109999110954.png)
-   GeoMajas:
    -   no feedback
-   52 North:
    -   no feedback




