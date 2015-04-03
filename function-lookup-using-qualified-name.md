

Contact:

[full name](http://docs.codehaus.org/display/~username)

Tracker:

<http://jira.codehaus.org/browse/GEOT-3871>
Tagline:

a function by any other name







-   [Description](#FunctionlookupusingqualifiedName-Description)
-   [Status](#FunctionlookupusingqualifiedName-Status)
-   [Tasks](#FunctionlookupusingqualifiedName-Tasks)
-   [API Changes](#FunctionlookupusingqualifiedName-APIChanges)
    -   [Filter](#FunctionlookupusingqualifiedName-Filter)
    -   [Documentation Changes](#FunctionlookupusingqualifiedName-DocumentationChanges)




Children:





Description {#FunctionlookupusingqualifiedName-Description}
===========

We have officially reached the limits of function lookup using a simple String. This limitation is
causing us a bit of pain on too fronts:

-   bridging between process and function is not a direct one to one unless we can qualify the
    function name with a namespace
-   the WFS 2.0 specification offers some syntactic sugar (known as operations) as an alternate way
    of using a function; this also requires a namespace.

Rather than add a namespace; we are going to recycle out **Name** class which is also used for
feature types; attribute types, process and anywhere else we need a qualified name. The **Name**
class is similar to Java **QName** but more lightweight and easier to hack with.

Status {#FunctionlookupusingqualifiedName-Status}
======

This proposal is being fast tracked as it is holding up the existing [Join
Support](Join-Support) proposal.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies)
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#FunctionlookupusingqualifiedName-Tasks}
=====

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


1.  ![(tick)](images/icons/emoticons/check.png) Add **Name** to the FunctionFactory interface as
    shown in BEFORE / AFTER ([GEOT-3871](http://jira.codehaus.org/browse/GEOT-3871))
2.  Update the docs to show an example of looking up a function using a **Name**
3.  Update the **Update** instructions showing people an example of how to update their
    **FunctionFactory**
4.  ![(warning)](images/icons/emoticons/warning.png) update CQL parser to respect qualified name
    (example "se:interpolate" )

API Changes {#FunctionlookupusingqualifiedName-APIChanges}
===========

Filter {#FunctionlookupusingqualifiedName-Filter}
------

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interface FunctionFactory {
    List<FunctionName> getFunctionNames();
    Function function(String name, List<Expression> args, Literal fallback );
}
class FunctionFinder {
    public findFunction(String name, List<Expression>  parameters)
    public findFunction(String name, List<Expression>  parameters, Literal fallback)
    ...
}
```



A quick code example:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Expression expr = ff.function("buffer",ff.property("geom"), ff.literal(0.3));
Expression expr2 = CQL.expression("buffer( geom, 0.3 )");
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interface FunctionFactory {
    List<FunctionName> getFunctionNames();
    Function function(String name, List<Expression> args, Literal fallback );
    Function function(Name name, List<Expression> args, Literal fallback );
}
class FunctionFinder {
    public findFunction(String name, List<Expression>  parameters)
    public findFunction(String name, List<Expression>  parameters, Literal fallback)
    public Function findFunction(Name name, List<Expression>  parameters)
    public Function findFunction(Name name, List<Expression>  parameters, Literal fallback)
    ...
}
```



A quick code example:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
// qualify buffer to use the Process implementation of buffer
Expression expr = ff.function( new NameImpl("jts","buffer"), ff.property("geom"), ff.literal(0.3), ff.literal(32), ff.literal("round") );

// unqualified name
Expression expr = ff.function( new NameImpl("buffer"), ff.property("geom"), ff.literal(32), ff.literal("round") );

// CQL - is this possible?
Expression expr = CQL.expression("jts:buffer( GEOM, 0.3, 32, 'round'");

// backwards compatibility
Expression expr = ff.function("buffer",ff.property("geom"), ff.literal(0.3));

// factory can split on ":" 
Expression expr = ff.function("jts:buffer",ff.property("geom"), ff.literal(0.3), ff.literal(32), ff.literal("round") );
```



Documentation Changes {#FunctionlookupusingqualifiedName-DocumentationChanges}
---------------------

The following documentation pages need attention after this change:

-   [Function Tutorial](http://docs.geotools.org/latest/userguide/tutorial/advanced/function.html)
-   [Factory Introduction](http://docs.geotools.org/latest/userguide/tutorial/advanced/factory.html)
-   [Filter (gt-opengis)](http://docs.geotools.org/latest/userguide/library/opengis/filter.html)
    Function example code need an example with Name
-   [Filter (gt-main)](http://docs.geotools.org/latest/userguide/library/main/filter.html) needs
    FunctionFactory example updated




