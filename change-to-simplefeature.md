

Motivation:

We are tired of working with flat features.

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive), [Justin
Deoliveira](http://docs.codehaus.org/display/~jdeolive), [Gabriel
Roldán](http://docs.codehaus.org/display/~groldan)

Tracker:

<http://jira.codehaus.org/browse/GEOT-1191>

Tagline:

Expected refactoring, performed during the FOSS4G code sprint


This page represents the **current** plan; for discussion please check the tracker link above.

Description {#ChangetoSimpleFeature-Description}
-----------

We are tired of working with flat features:

-   The GeoAPI project finally has a feature interface available that meets our needs
-   org.opengis.feature.simple.SimpleFeature matches our current expectations - we can do a search
    and replace in order to switch over
-   All code should be changed over to [Use
    SimpleFeatureBuilder](/pages/createpage.action?spaceKey=GEOTOOLS&title=Use+SimpleFeatureBuilder&linkCreation=true&fromPageId=79871)
    before this work proceeds

#### Status {#ChangetoSimpleFeature-Status}





This proposal was part of the FOSS4G code sprint; it was mostly approved as part\
 of the code sprint workplan.




<span class="error">dynamictasklist: task list macros declared inside wiki-markup macros are not
supported</span>






#### Resources {#ChangetoSimpleFeature-Resources}





There is a lot of ink split on this topic. If I gave you links you would only get confused.

If you would like to be confused:

-   [Community Schema Road Map](http://docs.codehaus.org/display/GEOTOOLS/Community+Schema+Road+Map)
-   [Feature Model Preparation](http://docs.codehaus.org/display/GEOTOOLS/Feature+Model+Preparation)







Tasks {#ChangetoSimpleFeature-Tasks}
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


#### The Strict Plan {#ChangetoSimpleFeature-TheStrictPlan}

We want to prevent a repeat of what happened with Filter, this plan breaks early and breaks often -
and then relaxes things for client code right before we ship.

1.  ![(tick)](images/icons/emoticons/check.png) [Use
    SimpleFeatureBuilder](/pages/createpage.action?spaceKey=GEOTOOLS&title=Use+SimpleFeatureBuilder&linkCreation=true&fromPageId=79871)
2.  ![(tick)](images/icons/emoticons/check.png) Make org.geotools.feature.FeatureImpl implement
    SimpleFeature
3.  ![(tick)](images/icons/emoticons/check.png) Move org.geotools.feature.Feature to legacy and
    deprecate
4.  ![(tick)](images/icons/emoticons/check.png) Add any methods needed to DefaultFeature
5.  ![(tick)](images/icons/emoticons/check.png) Change imports and API as required in geotools
    modules
6.  ![(tick)](images/icons/emoticons/check.png) Test like mad
7.  ![(tick)](images/icons/emoticons/check.png) Confirm uDig and GeoServer are happy and can build
8.  ![(tick)](images/icons/emoticons/check.png) Confirm uDig and GeoServer are just using
    SimpleFeature
9.  ![(tick)](images/icons/emoticons/check.png) Update documentation where needed (most of the
    documentation was created w/ this in mind)
    -   ![(tick)](images/icons/emoticons/check.png) [Feature Model
        Guide](http://docs.codehaus.org/display/GEOTDOC/Feature+Model+Guide) Code Example Page used
        during code sprint

10. ![(tick)](images/icons/emoticons/check.png) Release milestone release 2.5-M2)
11. ![(tick)](images/icons/emoticons/check.png) Revise based on experience (change to
    getDescriptor() and getId() )
12. ![(tick)](images/icons/emoticons/check.png) Release 2.5-RC0

API Changes {#ChangetoSimpleFeature-APIChanges}
-----------

#### BEFORE {#ChangetoSimpleFeature-BEFORE}



**org.geotools.feature.Feature**



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface Feature {
}
```



#### AFTER {#ChangetoSimpleFeature-AFTER}



**org.geotools.feature.Feature**



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
import org.opengis.feature.simple.SimpleFeature;

/**
 *
 * @deprecated Use simple feature
 */
public interface Feature implements SimpleFeature {
}
```



Documentation Changes {#ChangetoSimpleFeature-DocumentationChanges}
---------------------

Website:

-   Update [Upgrade to 2.5](Upgrade-to-2.5) instructions




