

Motivation:

DataStore allows access to SimpleFeature, we need to access Feature as well

Contact:

[Gabriel Roldán](https://github.com/groldan), [Jody
Garnett](https://github.com/jodygarnett)

Tracker:

<https://osgeo-org.atlassian.net/browse/GEOT-1701>
Tagline:

:green_heart: introduce `org.opengis.geoapi.Feature`


This page represents the **current** plan; for discussion please check the tracker link above.

Description 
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

#### Status 

Voting took place at [today's IRC
meeting](http://docs.codehaus.org/display/GEOTOOLS/2008/02/11/IRC+LOGS+February+11th) over the
approach \#1(Generics + DataStore superclass), see [Dry Run at
DataAccess+Story](/pages/createpage.action?spaceKey=GEOTOOLS&title=Dry+Run+at+DataAccess%2BStory&linkCreation=true&fromPageId=65208332)
for a summary.

-   [Andrea Aime](https://github.com/aaime) 0
-   [Ian Turton](https://github.com/ianturton)
-   [Justin Deoliveira](https://github.com/jdeolive) +1
-   [Jody Garnett](https://github.com/jodygarnett) +1
-   [Martin Desruisseaux](https://github.com/desruisseaux) +1
-   [Simone Giannecchini](https://github.com/simboss) +1

## Tasks 

*This section is used to make sure your proposal is complete (did you remember documentation?) and
has enough paid or volunteer time lined up to be a success*

            | :white_check_mark: | :no_entry: | :warning:               | :negative_squared_cross_mark: |
------------|--------------------|------------|-------------------------|-------------------------------|
no progress | done               | impeded    | lack mandate/funds/time | volunteer needed              |

1.  :white_check_mark: Introduce DataAccess level classes
2.  :white_check_mark: Allow DataStore level classes to extend; patching up
    implementations as needed
3.  :white_check_mark: Update and test GeoServer
4.  :white_check_mark: Update and test uDig (and axios community edit
    tools)
5.  :white_check_mark: Update the user guide

API Changes 
===========

The API changes needed are minimal and respect the current interfaces and behaviour. The general
strategy is to pull up the common methods from DataStore to a superclass and parametrize as per the
Feature and FeatureType flavor they use.

BEFORE 
------

```java
/** @since 2.0 */
interface DataStore{
   void createSchema(SimpleFeatureType featureType);
   SimpleFeatureType getSchema(String typeName) throws IOException;
   FeatureSource getFeatureSource(String typeName);
   ...
}
```

AFTER 
-----

```java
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

BEFORE 
------

```java
/** @since 2.0 */
public interface FeatureSource {
   FeatureCollection getFeatures(Query query);
   SimpleFeatureType getSchema();
   DataStore getDataStore();
}
```

AFTER 
-----

```java
/** @since 2.0 */
public interface FeatureSource<T extends FeatureType, F extends Feature> {
   FeatureCollection<T,F> getFeatures(Query query);
   T getSchema();
   DataAccess<T, F> getDataStore();
}
```

Documentation Changes 
=====================

-   Developers Guide will need a section on adding a DataAccess api that has the right feel
-   [Data Module](http://docs.codehaus.org/display/GEOTOOLS/Data+Module) from the [Module
    matrix](http://docs.codehaus.org/display/GEOTOOLS/Module+Matrix) page
-   [Upgrade to 2.5](Upgrade-to-2.5)
-   <https://github.com/geotools/geotools/tree/master/gt/demo/example/>
-   [User Guide](http://docs.geotools.org/latest/userguide/)
-   [Home](http://docs.codehaus.org/display/GEOT/Home)




Attachments: 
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





