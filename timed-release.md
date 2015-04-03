

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive) [Andrea
Aime](http://docs.codehaus.org/display/~aaime)

Tracker:

<https://jira.codehaus.org/browse/GEOT-4182>
Tagline:

is it time?







-   [Description](#TimedRelease-Description)
-   [Status](#TimedRelease-Status)
-   [Tasks](#TimedRelease-Tasks)




Children:





Description {#TimedRelease-Description}
===========

Switch to a timed release cycle for GeoTools.

The expected benefits are:

-   reducing the delay between releases
-   predictability for our customers (and downstream projects)
-   reduce the significance of a feature missing a release (just catch the next release train)
-   easier to plan, and acquire resources, to make each release

This proposal requires:

-   significant automation (to reduce the time taken to prepare a release)
-   resource commitment from participating organisation

This proposal is made in conjunction with [GSIP 77 - Time boxed release
model](http://geoserver.org/display/GEOS/GSIP+77+-+Time+boxed+release+model) - review this page for
more details including proposed release schedule

-   -   stable: monthly release, available for bug fixes,new features that do not change API or
        stability
    -   master: six month release cycle\
        -   1-4: initially open for change proposals
        -   5-6: locked down from release candidate through to release

Community support:

-   uDig PSC supports this release cycle, will remain on trunk and may issue the occasional
    "milestone" release

Status {#TimedRelease-Status}
======

This proposal has the support of:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#TimedRelease-Tasks}
=====

 


 
no progress

![(tick)](images/icons/emoticons/check.png)

done

![(error)](images/icons/emoticons/error.png)

impeded

![(warning)](images/icons/emoticons/warning.png)

lack mandate/funds/time

![(question)](images/icons/emoticons/help_16.png)

volunteer needed


1.  ![(tick)](images/icons/emoticons/check.png) JD: Automation for release process
2.  JG: Updated developers guide\
    -   Release - new procedure page documenting the release cycle
    -   [How to Cut a release](http://docs.geotools.org/latest/developer/procedures/release.html) -
        provide instructions on how to run the scripts
    -   [Roles](http://docs.geotools.org/latest/developer/roles/index.html) - responsibilities
        updated to reflect release cycle restrictions
    -   [GeoTools change
        proposal](http://docs.geotools.org/latest/developer/procedures/proposal.html) - update to
        note the restrictions placed on proposals during the release cycle 
    -   [Working on a stable
        branch](http://docs.geotools.org/latest/developer/procedures/stable.html)
    -   [Hacking](http://docs.geotools.org/latest/developer/procedures/hack.html) - or how to take
        part




