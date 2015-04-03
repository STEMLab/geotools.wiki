

Contact:

[full name](http://docs.codehaus.org/display/~username)

Tracker:

<http://jira.codehaus.org/browse/GEOT-2376>

Tagline:

modifyFeatures(Name,Value,Filter)


This page represents the **current** plan; for discussion please check the tracker link above.






-   [Description](#FeatureStoremodifyFeaturebyName-Description)
    -   [API CHANGE](#FeatureStoremodifyFeaturebyName-APICHANGE)
-   [Status](#FeatureStoremodifyFeaturebyName-Status)
    -   [Tasks](#FeatureStoremodifyFeaturebyName-Tasks)








Description {#FeatureStoremodifyFeaturebyName-Description}
===========

I have a bug assigned to me, [GEOT-2376](http://jira.codehaus.org/browse/GEOT-2376) covering what
appears to be a mistake early on when defining FeatureStore. The modifyFeature methods both take an
AttributeDescriptor, rather then a Name.

There are a couple of drawbacks to this:

-   it introduced the possibility of error (the user has to look up the exactly correct attribute
    descriptor).
-   It "mixing up "query" api with "metadata" description (a mistake me made earlier when Filter
    required an AttributeType)
-   it is needlessly complicated

To back up this bug a code review of all feature store implementations show that:

-   implementors noticed the waste of time and simply use the provided AttributeDescriptor as as
    String (using descriptor.getLocalName())
-   i the case of JDBCDataStore they look up the correct attribute descriptor by Name and silently
    substitute.

API CHANGE {#FeatureStoremodifyFeaturebyName-APICHANGE}
----------

Before:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interface implements FeatureStore<T,F> extends FeatureSource<T,F> {
   ...
   modifyFeature( AttributeDescriptor type, Object value, Filter filter );
   modifyFeature( AttributeDescriptor type[], Object value[], Filter filter );
   ...
}
```



After:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interface implements FeatureStore<T,F> extends FeatureSource<T,F> {
   ...
   modifyFeature( Name name, Object value, Filter filter );

   @deprecated
   modifyFeature( AttributeDescriptor type, Object value, Filter filter );

   modifyFeature( Name names[], Object values[], Filter filter );

   @deprecated
   modifyFeature( AttributeDescriptor type[], Object value[], Filter filter );
   ...
}
```



The patch also updates implementations and passes tests when applied against 2.6.x at the time of
writing.

Related:

-   It would be kind to add SimpleFeatureStore implementations that take a String should that
    proposal be accepted.

Status {#FeatureStoremodifyFeaturebyName-Status}
======

This bug report now needs a proposal as it reflects an api change; the patch is ready.

Proposal accepted; applied to trunk:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton +1](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +0
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#FeatureStoremodifyFeaturebyName-Tasks}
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


1.  Apply patch from <http://jira.codehaus.org/browse/GEOT-2376> to trunk
    -   May wish to update SimpleFeatureStore with modifyFeature( String name, Object value, Filter
        filter ) and modifyFeatures( String name[], Object value[], Filter filter )

<!-- -->

1.  Update example code




