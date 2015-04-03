

Motivation:

Try out Csv2Shp tutorial with someone new, now try it with someone new to Java

Contact:

[full name](http://docs.codehaus.org/display/~username)

Tracker:

<http://jira.codehaus.org/browse/GEOT-3051>

Tagline:

\<SimpleFeatureType,SimpleFeature\>\>


I have had enough of generics being used in the core experience of new users; it makes the code
complicated.






-   [Description](#CleanupGenericsfromDataStore-Description)
    -   [The Mess](#CleanupGenericsfromDataStore-TheMess)
    -   [Introduce SimpleFeatureSource](#CleanupGenericsfromDataStore-IntroduceSimpleFeatureSource)
    -   [Introduce
        SimpleFeatureCollection](#CleanupGenericsfromDataStore-IntroduceSimpleFeatureCollection)
-   [Status](#CleanupGenericsfromDataStore-Status)
    -   [Tasks](#CleanupGenericsfromDataStore-Tasks)








Description {#CleanupGenericsfromDataStore-Description}
===========

The [DataAccess super class for DataStore](DataAccess-super-class-for-DataStore) had a
couple of options for introducing geoapi feature into the codebase; and chose to do so with the
minimal number of clasess. To accomplish this the use of generics was used to allow those classes to
be specific.

The Mess {#CleanupGenericsfromDataStore-TheMess}
--------

Current relationship:



    public interface DataAccess<T,F> {
      ...
      FeatureSource<T,F> getFeatureSource(Name)
      T getSchema(Name);
    }
    public interface DataStore extends DataAccess<SimpleFeatureType, SimpleFeature> {
      ...
    }



Win? Well DataStore is "clean" and did not require more detail, but ... the **basic** example for
geotools now looks like this:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
String typeName = newDataStore.getTypeNames()[0];
   FeatureSource<SimpleFeatureType,SimpleFeature> featureSource =
        (<SimpleFeatureType,SimpleFeature>) newDataStore.getFeatureSource(typeName);

   if (featureSource instanceof FeatureStore<?,?>) {
       FeatureStore<SimpleFeatureType,SimpleFeature> featureStore =
           (FeatureStore<SimpleFeatureType,SimpleFeature>) featureSource;
       ...
   }
   } else {
       System.out.println(typeName + " does not support read/write access");
       System.exit(1);
   }
```



It get's worse when you add FeatureCollection\<SimpleFeatureType,SimpleFeature\> into the mix...

Introduce SimpleFeatureSource {#CleanupGenericsfromDataStore-IntroduceSimpleFeatureSource}
-----------------------------

The other option for [DataAccess super class for
DataStore](DataAccess-super-class-for-DataStore) was to introduce super classes for
FeatureSource and use type narrowing rather then generics:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface DataAccess {
  ...
  Source getFeatureSource(Name)
  FeatureType getSchema(Name);
}
public interface DataStore extends DataAccess<SimpleFeatureType, SimpleFeature> {
  FeatureSource getFeatureSource(Name);
  SimpleFeatureType getSchema();
}
```



That is water under the bridge (we cannot change now without breaking client code) - but the
approach still needs to be used.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface DataAccess<T,F> {
  ...
  FeatureSource<T,F> getFeatureSource(Name)
  T getSchema(Name);
}
public interface DataStore extends DataAccess<SimpleFeatureType, SimpleFeature> {
  SimpleFeatureSource getFeatureSource(Name)
  SimpleFeatureType getSchema( Name );
}
public interface SimpleFeatureSource extends FeatureSource<SimpleFeatureType,SimpleFeature>{
  // no changed api
}
public interface SimpleFeatureStore extends FeatureStore<SimpleFeatureType,SimpleFeature>, SimpleFeatureSource {
  // no changed api
}
public interface SimpleFeatureSource extends SimpleFeatureSource<SimpleFeatureType,SimpleFeature>, SimpleFeatureStore {
  // no changed api
}
```



This does not represent any new methods; SimpleFeatureSource simply extends
FeatureSource\<SimpleFeatureType,SimpleFeature\>; it represents the same API and does not break any
client code. Some of the implementation code does have to change; but if they are extending geotools
implementations the above patch takes care of it.

There is small patch for just the change up to this point:
<http://jira.codehaus.org/browse/GEOT-3051> patch simplefeaturesource.patch

Introduce SimpleFeatureCollection {#CleanupGenericsfromDataStore-IntroduceSimpleFeatureCollection}
---------------------------------

The other half of the mess is all the generics around the use of FeatureCollection.

The approach is the same:

-   introduce SimpleFeatureCollection extends FeatureCollection\<SimpleFeatureType,SimpleFeature\>
-   Modify SimpleFeatureSource to return SimpleFeatureCollection
-   Update the GeoTools implementations to refer to the new user interface (literally search and
    replace)



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface DataAccess<T,F> {
  ...
  FeatureSource<T,F> getFeatureSource(Name)
  T getSchema(Name);
}
public interface DataStore extends DataAccess<SimpleFeatureType, SimpleFeature> {
  SimpleFeatureSource getFeatureSource(Name)
  SimpleFeatureType getSchema( Name );
}
public interface SimpleFeatureSource extends FeatureSource<SimpleFeatureType,SimpleFeature>{
    // changed api to type narrow to SimpleFeatureCollection
    SimpleFeatureCollection getFeatures();
    SimpleFeatureCollection getFeatures(Filter filter);
    SimpleFeatureCollection getFeatures(Query);
}
public interface SimpleFeatureCollection extends FeatureCollection<SimpleFeatureType,SimpleFeature {
}
```



This is represented as simplefeaturecollection.patch - the creation of the patch went smoothly; in
the few cases where a feature collection was actually generic I created a copy rather then take away
a class usable by App schema.

-   MaxFeaturesFeatureCollection copied to MaxSimpleFeatureCollection
-   ...

Branch:

-   contains both of the above patches
-   based on email discussion SimpleFeatureIterator was added into the mix

Status {#CleanupGenericsfromDataStore-Status}
======

This proposal is made on April 25th, given the nature of the patch I would like to move quickly on
it.

To facilitate review a branch is created here:

-   <http://svn.osgeo.org/geotools/branches/simple-features/>

Voting has started:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +0 (concerned about schedule)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#CleanupGenericsfromDataStore-Tasks}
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


1.  ![(tick)](images/icons/emoticons/check.png) Introduce SimpleFeatureSource,
    SimpleFeatureCollection, SimpleFeatureIterator to trunk
    -   SimpleFeatureStore may wish to have modifyFeature methods that take a String rather then
        AttributeDescriptor or Name

2.  Update documentation examples/workbooks




