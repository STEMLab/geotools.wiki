

Motivation:

FilterFactory2 causes some confusion

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive)

Issue:
<https://jira.codehaus.org/browse/GEOT-3056>
Tagline:

Pull up methods from FilterFactory2







-   [Description](#FilterFactorycleanup-Description)
-   [Status](#FilterFactorycleanup-Status)
    -   [Tasks](#FilterFactorycleanup-Tasks)
    -   [API Changes](#FilterFactorycleanup-APIChanges)
    -   [Documentation Changes](#FilterFactorycleanup-DocumentationChanges)




Children:





Description {#FilterFactorycleanup-Description}
===========

Out of discussion with Micheal Bedward it seems that FilterFactory2 is the cause for some confusion.

Formally this is the difference between:

-   FilterFactory - strictly limited to the data structure defined by Filter specifications
-   FilterFactory2 - allows for extensions unique to the GeoTools project

Taking a look at the issue today I also note that many methods accept a literal ISO Geometry;\
 since we don't use that in practice this results in a lot of useless methods that nobody\
 will ever call.

Status {#FilterFactorycleanup-Status}
======

This proposal is under construction.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies)
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) (current OSGeo representative)
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#FilterFactorycleanup-Tasks}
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


1.  Moves all methods into FilterFactory
    -   Pull up methods into FilterFactory; update javadocs to indiacte what is "Strict" and what is
        a geotools extension

2.  Allows methods that expected a literal ISO Geometry to accept a JTS geometry.
    -   Change methods using an ISO Geometry to take a Object instead

3.  Update default implementation

API Changes {#FilterFactorycleanup-APIChanges}
-----------

BEFORE



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface FilterFactory {
    ...
    /** Checks if the feature's geometry touches, but does not overlap with the geometry held by this object. */
    Touches touches(String propertyName, Geometry geometry);
    ...
}
public interface FilterFactory2 extends FilterFactory {
    /** Checks if the feature's geometry touches, but does not overlap with the geometry held by this object. */
    Touches     touches(Expression propertyName1, Expression geometry2);
}
```



AFTER



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface FilterFactory {
    ...
    /** Checks if the feature's geometry touches, but does not overlap with the geometry held by this object. */
    Touches touches(String propertyName, Object geometry);
    /**
     * GeoTools extension to check if a geometry touches, but does not overlap with a second geometry.
     */
    Touches     touches(Expression propertyName1, Expression geometry2);
    ...
}
public interface FilterFactory2 extends FilterFactory {
    // empty
}
```



Documentation Changes {#FilterFactorycleanup-DocumentationChanges}
---------------------

*Code examples won't be effected by this proposal.*




