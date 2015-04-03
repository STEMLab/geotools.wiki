

Motivation:

DataStore allows access to SimpleFeature, we need to access Feature as well

Contact:

[Gabriel Roldán](http://docs.codehaus.org/display/~groldan), [Jody
Garnett](http://docs.codehaus.org/display/~jive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-1701>
Tagline:

![(green star)](images/icons/emoticons/star_green.png) introduce `org.opengis.geoapi.Feature`


This page represents the **current** plan; for discussion please check the tracker link above.

Description {#DataAccesssuperclassforDataStore-Description}
-----------

This proposal:

-   introduces DataAccess as a super class of DataStore
-   traditional DataStore methods are maintained; often type narrowing a method in DataAccess
-   client code can be written against DataAccess for the general case; DataStore offers more
    specific that can make use of the SimpleFeature assumption
-   this proposal covers a naming convention / design stratagy that can be used for GridAccess as
    well

Additional information:

-   [Data Access Design Goals](Data-Access-Design-Goals)
-   [Dry Run at DataAccess Story](Dry-Run-at-DataAccess-Story)

#### Status {#DataAccesssuperclassforDataStore-Status}

Voting took place at [today's IRC
meeting](http://docs.codehaus.org/display/GEOTOOLS/2008/02/11/IRC+LOGS+February+11th) over the
approach \#1(Generics + DataStore superclass), see [Dry Run at
DataAccess+Story](/pages/createpage.action?spaceKey=GEOTOOLS&title=Dry+Run+at+DataAccess%2BStory&linkCreation=true&fromPageId=65208332)
for a summary.

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) 0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +1

Tasks {#DataAccesssuperclassforDataStore-Tasks}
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


1.  ![(tick)](images/icons/emoticons/check.png) Introduce DataAccess level classes
2.  ![(tick)](images/icons/emoticons/check.png) Allow DataStore level classes to extend; patching up
    implementations as needed
3.  ![(tick)](images/icons/emoticons/check.png) Update and test GeoServer
4.  ![(tick)](images/icons/emoticons/check.png) Update and test uDig (and axios community edit
    tools)
5.  ![(tick)](images/icons/emoticons/check.png) Update the user guide

API Changes {#DataAccesssuperclassforDataStore-APIChanges}
===========

The API changes needed are minimal and respect the current interfaces and behaviour. The general
strategy is to pull up the common methods from DataStore to a superclass and parametrize as per the
Feature and FeatureType flavor they use.

BEFORE {#DataAccesssuperclassforDataStore-BEFORE}
------



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
/** @since 2.0 */
interface DataStore{
   void createSchema(SimpleFeatureType featureType);
   SimpleFeatureType getSchema(String typeName) throws IOException;
   FeatureSource getFeatureSource(String typeName);
   ...
}
```



AFTER {#DataAccesssuperclassforDataStore-AFTER}
-----



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
/** @since 2.5 */
interface DataAccess<T extends FeatureType, F extends Feature>{
    List<Name> getNames();
    void createSchema(T featureType);
    T getSchema(Name name);
    FeatureSource<T,F> getFeatureSource(Name typeName);
    ....
}
/** @since 2.0 */
interface DataStore extends DataAccess<SimpleFeatureType, SimpleFeature>{
   void createSchema(SimpleFeatureType featureType);
   /** @since 2.0 */
   SimpleFeatureType getSchema(String typeName) throws IOException;
   /** @since 2.5 */
   SimpleFeatureType getSchema(Name typeName) throws IOException;
   FeatureSource<SimpleFeatureType,SimpleFeature> getFeatureSource(String typeName);
   ...
}
```



BEFORE {#DataAccesssuperclassforDataStore-BEFORE.1}
------



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
/** @since 2.0 */
public interface FeatureSource {
   FeatureCollection getFeatures(Query query);
   SimpleFeatureType getSchema();
   DataStore getDataStore();
}
```



AFTER {#DataAccesssuperclassforDataStore-AFTER.1}
-----



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
/** @since 2.0 */
public interface FeatureSource<T extends FeatureType, F extends Feature> {
   FeatureCollection<T,F> getFeatures(Query query);
   T getSchema();
   DataAccess<T, F> getDataStore();
}
```



Documentation Changes {#DataAccesssuperclassforDataStore-DocumentationChanges}
=====================

-   Developers Guide will need a section on adding a DataAccess api that has the right feel
-   [Data Module](http://docs.codehaus.org/display/GEOTOOLS/Data+Module) from the [Module
    matrix](http://docs.codehaus.org/display/GEOTOOLS/Module+Matrix) page
-   [Upgrade to 2.5](Upgrade-to-2.5)
-   <http://svn.geotools.org/geotools/trunk/gt/demo/example/>
-   [Home](http://docs.codehaus.org/display/GEOTDOC/Home)
-   [Home](http://docs.codehaus.org/display/GEOT/Home)




Attachments: {#attachments .pageSectionTitle}
------------



![](images/icons/bullet_blue.gif) [featurelocking.gif](attachments/65208332/66715649.gif)
(image/gif)\
 ![](images/icons/bullet_blue.gif) [featurestore.gif](attachments/65208332/65372168.gif)
(image/gif)\
 ![](images/icons/bullet_blue.gif) [featuresource.gif](attachments/65208332/65896450.gif)
(image/gif)\
 ![](images/icons/bullet_blue.gif) [DataStore\_after.gif](attachments/65208332/65896449.gif)
(image/gif)\
 ![](images/icons/bullet_blue.gif) [featuresource.gif](attachments/65208332/65372169.gif)
(image/gif)\
 ![](images/icons/bullet_blue.gif) [featurelocking.gif](attachments/65208332/65372167.gif)
(image/gif)\





