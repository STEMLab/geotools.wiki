

Motivation:

*Why bother*

Contact:

[full name](http://docs.codehaus.org/display/~username)

Tracker:

<http://jira.codehaus.org/browse/GEOT-3055>

Tagline:

Query vs DefaultQuery


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#QueryasClass-Description)
-   [Status](#QueryasClass-Status)
    -   [Tasks](#QueryasClass-Tasks)








Description {#QueryasClass-Description}
===========

Query is an interface with a single implementation ... DefaultQuery. As such it is not earning its
keep and represents needless complexity.

To simplify turn Query into a class and pull up method implementations from DefaultQuery:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
class Query {
  ...
  public String getHandle() {
    return this.handle;
  }
  ...
}
class DefaultQuery extends Query {
  // empty
}
```



Patch is available on the attached bug report; it also updates the query Java docs (something else
that can be improved without a proposal).

Status {#QueryasClass-Status}
======

This proposal is ready; there is a patch that can be applied.

We are done and the patch has been applied to 2.7.x!

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +1

Tasks {#QueryasClass-Tasks}
-----

*This section is used to make sure your proposal is complete (did you remember documentation?) and
has enough paid or volunteer time lined up to be a success*


 

no progress

![(tick)](images/icons/emoticons/check.png)

done

![(error)](images/icons/emoticons/error.png)

impeded

![(warning)](images/icons/emoticons/warning.png)

lack mandate/funds/time

![(question)](images/icons/emoticons/help_16.png)

volunteer needed


1.  Apply patch from <http://jira.codehaus.org/browse/GEOT-3055>
2.  Update example code




