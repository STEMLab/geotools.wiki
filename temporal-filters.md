

Motivation:

*Temporal filter support based on FES 2.0 spec*

Contact:

[Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-2367>
Tagline:

Temporal filter support based on FES 2.0 spec







-   [Description](#TemporalFilters-Description)
-   [Status](#TemporalFilters-Status)
-   [Tasks](#TemporalFilters-Tasks)
    -   [Roll gt-temporal into gt-main](#TemporalFilters-Rollgt-temporalintogt-main)
    -   [Add temporal filter interfaces to
        gt-opengis](#TemporalFilters-Addtemporalfilterinterfacestogt-opengis)
    -   [Implement filter interfaces in
        gt-main](#TemporalFilters-Implementfilterinterfacesingt-main)
    -   [Update FilterVisitor implementations](#TemporalFilters-UpdateFilterVisitorimplementations)
-   [API Changes](#TemporalFilters-APIChanges)
    -   [FilterVisitor](#TemporalFilters-FilterVisitor)
    -   [Documentation Changes](#TemporalFilters-DocumentationChanges)




Children:





Description {#TemporalFilters-Description}
===========

The new version of the filter encoding specification (FES 2.0) adds 14 filter operators for temporal
filters. Operations take a mix of two types of operands:

1.  A single instance in time (TM\_Instant)
2.  A time range or period (TM\_Period)

The following table outlines the semantics of the new operators:


Operation

t1,t2

t1[],t2

t1,t2[]

t1[],t2[]

After

t1 \> t2

t1.start \> t2

t1 \> t2.end

t1.start \> t2.end

Before

t1 \< t2

t1.end \< t2

t1 \< t2.start

t1.end \< t2.start

Begins

 

 

t1 = t2.start

t1.start = t2.start and t1.end \< t2.end

BegunBy

 

t1.start = t2

 

t1.start = t2.start and t1.end \> t2.end

TContains

 

t1.start \< t2 \< t1.end

 

t1.start \< t2.start and t2.end \< t1.end

During

 

 

t2.start \< t1 \< t2.end

t1.start \> t2.start and t1.end \< t2.end

EndedBy

 

t1.end = t2

 

t1.start \< t2.start and t1.end = t2.end

Ends

 

 

t1 = t2.end

t1.start \> t2.start and t1.end = t2.end

TEquals

t1 = t2

 

 

t1.start = t2.start and t1.end = t2.end

Meets

 

 

 

t1.end = t2.start

MetBy

 

 

 

t1.start = t2.end

TOverlaps

 

 

 

t1.start \< t2.start and t1.end \> t2.start and t1.end \< t2.end

OverlappedBy

 

 

 

t1.start \> t2.start and t1.start \< t2.end and t1.end \> t2.end

AnyInteracts

 

 

 

 


The `gt-temporal` module contains classes that implement many of the parts of .... They are used as
the basis of implementing above operators.

Status {#TemporalFilters-Status}
======

This proposal is completed.

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +0
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#TemporalFilters-Tasks}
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


1.  ![(tick)](images/icons/emoticons/check.png) Roll gt-temporal into gt-main
2.  ![(tick)](images/icons/emoticons/check.png) Add temporal filter interfaces to gt-opengis
3.  ![(tick)](images/icons/emoticons/check.png) Implement filter interfaces in gt-main
4.  ![(tick)](images/icons/emoticons/check.png) Update FilterVisitor implementations
5.  Update wiki module matrix
6.  Add to the [upgrade](http://docs.geotools.org/latest/userguide/welcome/upgrade.html) to 8.0
    instructions
7.  jg: Update the user guide sphinx docs and java examples

#### Roll gt-temporal into gt-main {#TemporalFilters-Rollgt-temporalintogt-main}

Currently the `gt-temporal` module sits standalone and is not used by any existing module. To
prevent the proliferation of another core module the classes from `gt-temporal` will be rolled into
`gt-main`.

#### Add temporal filter interfaces to gt-opengis {#TemporalFilters-Addtemporalfilterinterfacestogt-opengis}

The existing filter model interfaces are defined in `gt-opengis`. Following suite the new filter
interfaces will be defined alongside. This involves the core set of interfaces and updates to
`FilterFactory`, `FilterVisitor`, and `FilterCapabilities`.

#### Implement filter interfaces in gt-main {#TemporalFilters-Implementfilterinterfacesingt-main}

To compliment the new interfaces. The filter operations will utilize `gt-temporal` classes... most
notably `TemporalOrder.relativePosition()` which is used to compute the relatioships described above
between two temporal objects.

#### Update FilterVisitor implementations {#TemporalFilters-UpdateFilterVisitorimplementations}

There are a number of filter visitor implementations that require update with the new methods. In
some cases where temporal constructs are not supported directly or do not apply to the visitor the
new methods will simply throw `UnsupportdOperationException`.

API Changes {#TemporalFilters-APIChanges}
===========

FilterVisitor {#TemporalFilters-FilterVisitor}
-------------

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
FilterVisitor {
  ...
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
FilterVisitor {
  visit(After)
  visit(Before)
  ...
}
```



The only breaking change will be the `FilterVisitor` implementations. All other api changes are
additions.

Documentation Changes {#TemporalFilters-DocumentationChanges}
---------------------

-   Add to the [upgrade](http://docs.geotools.org/latest/userguide/welcome/upgrade.html) to 8.0
    instructions
-   [gt-opengis filter api](http://docs.geotools.org/latest/userguide/library/opengis/filter.html)
    update with a section for temporal filters
-   [gt-main filter examples](http://docs.geotools.org/latest/userguide/library/main/filter.html)
    update with temporal examples
-   [gt-main](http://docs.geotools.org/latest/userguide/library/main/index.html) will need a new
    page for the utility classes from gt-temporal




