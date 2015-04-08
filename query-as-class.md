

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



```java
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
-   [Christian Mueller](https://github.com/mcrmcr) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](https://github.com/jodygarnett) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](https://github.com/simboss) +1

Tasks {#QueryasClass-Tasks}
-----

*This section is used to make sure your proposal is complete (did you remember documentation?) and
has enough paid or volunteer time lined up to be a success*


 

no progress

:white_check_mark:

done

:no_entry:

impeded

:warning:

lack mandate/funds/time

:negative_squared_cross_mark:

volunteer needed


1.  Apply patch from <http://jira.codehaus.org/browse/GEOT-3055>
2.  Update example code




