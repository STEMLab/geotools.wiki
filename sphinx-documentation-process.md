

Motivation:

*Finalize sphinx documentation practice*

Contact:

[Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-3114>

Tagline:

Sphinx documentation process


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#SphinxDocumentationProcess-Description)
    -   [Doc Organization](#SphinxDocumentationProcess-DocOrganization)
    -   [Doc Generation](#SphinxDocumentationProcess-DocGeneration)
    -   [Doc Assembly](#SphinxDocumentationProcess-DocAssembly)
    -   [Doc Continuous Build](#SphinxDocumentationProcess-DocContinuousBuild)
-   [Status](#SphinxDocumentationProcess-Status)
    -   [Tasks](#SphinxDocumentationProcess-Tasks)
    -   [API Changes](#SphinxDocumentationProcess-APIChanges)
    -   [Documentation Changes](#SphinxDocumentationProcess-DocumentationChanges)




Children:





Description {#SphinxDocumentationProcess-Description}
===========

This proposal outlines a process for generating and managing project documentation with Sphinx.

Doc Organization {#SphinxDocumentationProcess-DocOrganization}
----------------

Documentation will be organized into three categories:

\#. user guide\
 \#. developer guide\
 \#. web site

And reorganized in svn as follows:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
trunk/
  docs/
    devel/
    user/
    web/
  modules/
  ...
```



Doc Generation {#SphinxDocumentationProcess-DocGeneration}
--------------

The maven build will be updated to build documentation. This will involve having maven invoke the
sphinx-build utility (through ant). With this building documentation will be no different than
building a regular module.

Doc Assembly {#SphinxDocumentationProcess-DocAssembly}
------------

The assembly process that produces the bin and src artifacts will be updated. A third assembly will
be added for the user guide. And potentially a fourth for the developer guide.

Doc Continuous Build {#SphinxDocumentationProcess-DocContinuousBuild}
--------------------

The hudson server will be updated to build docs continuously in the same manner the rest of the code
base is built when changes occur. On successful builds the latest version of the documentation will
be published.

Status {#SphinxDocumentationProcess-Status}
======

Completed.

Voting:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1 (current OSGeo representative)
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +1

Tasks {#SphinxDocumentationProcess-Tasks}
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


1.  Reorganize docs in svn ![(tick)](images/icons/emoticons/check.png)
2.  Add doc generation to maven build ![(tick)](images/icons/emoticons/check.png)
3.  Update assembly to produce doc artifacts ![(tick)](images/icons/emoticons/check.png)
4.  Add doc build to build server ![(tick)](images/icons/emoticons/check.png)
5.  Modify doc build to push out new website on updates![(tick)](images/icons/emoticons/check.png)
6.  Port wiki content ![(tick)](images/icons/emoticons/check.png)

API Changes {#SphinxDocumentationProcess-APIChanges}
-----------

n/a

Documentation Changes {#SphinxDocumentationProcess-DocumentationChanges}
---------------------

Docs currently living in `web` will be separated and moved into `docs`.




