

Motivation:

FeatureCollection is not a java.util.Collection

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive),[Michael
Bedward](http://docs.codehaus.org/display/~mbedward),[Andrea
Aime](http://docs.codehaus.org/display/~aaime)

Tracker:

<https://jira.codehaus.org/browse/GEOT-4181>

Tagline:

remove methods that assume in-memory model


This page represents the **current** plan; for discussion please check the tracker link above.






-   [History and Motivation](#FeatureCollectioncleanup-HistoryandMotivation)
-   [Bring back FeatureResult](#FeatureCollectioncleanup-BringbackFeatureResult)
    -   [Remove the CollectionListener](#FeatureCollectioncleanup-RemovetheCollectionListener)
    -   [DefaultFeatureCollection](#FeatureCollectioncleanup-DefaultFeatureCollection)
    -   [Remove Iterator Methods](#FeatureCollectioncleanup-RemoveIteratorMethods)
    -   [Remove Collection Methods](#FeatureCollectioncleanup-RemoveCollectionMethods)
    -   [getSchema and getDescriptor()](#FeatureCollectioncleanup-getSchemaandgetDescriptor())
    -   [FeatureCollection](#FeatureCollectioncleanup-FeatureCollection)
    -   [DataUtilities ](#FeatureCollectioncleanup-DataUtilities)
    -   [FeatureCollection
        Implementations](#FeatureCollectioncleanup-FeatureCollectionImplementations)
-   [Status](#FeatureCollectioncleanup-Status)
    -   [Tasks](#FeatureCollectioncleanup-Tasks)
    -   [Documentation Changes](#FeatureCollectioncleanup-DocumentationChanges)
    -   [Upgrade Instructions](#FeatureCollectioncleanup-UpgradeInstructions)
        -   [FeatureCollection Add](#FeatureCollectioncleanup-FeatureCollectionAdd)
        -   [FeatureCollection Iterator](#FeatureCollectioncleanup-FeatureCollectionIterator)
        -   [FeatureCollection close method](#FeatureCollectioncleanup-FeatureCollectionclosemethod)




Children:





History and Motivation {#FeatureCollectioncleanup-HistoryandMotivation}
======================

FeatureCollection needs to lighten up to be happy; the original FeatureCollection implementation was
a java.util.Collection offering iterator based access to features stored in memory. When the data
access layer was rewritten for DataStore the concept of a FeatureResults was introduced wich could
be thought of as a "prepared statement" (able to fetch results each time it was asked). This is a
nice light weight "streaming" model for data access that does not force us to load the data into
memory.

The intension was to treat it a bit more like a Java ResultSet (so several iterators could be open
against the same paged results). But the road to hell is paved with good intensions.

And the FeatureResults interface was in for some hell: [2.1.x](2.1.x) [Bring Back
FeatureCollection](Bring-Back-FeatureCollection) was a last ditch community lead request
to bring back the FeatureCollection api and allow iterators to be used (thus not existing current
code). The compromise that was reached was to ask users to FeatureCollection.close( Iterator ) each
iterator after use; so that we could still offer a nice streaming based approach to data access.

For GeoTools 2.5.x we made the migration to Java 5 and we could no longer allow FeatureCollection to
implement java.util.Collection because of the new "for each" syntax did not offer a callback for us
to close our iterators. Justin started [Focus FeatureSource around FeatureReader and
FeatureWriter](Focus-FeatureSource-around-FeatureReader-and-FeatureWriter), however
all we had time for was the bare minimum to make Java 5 not a fatal opportunity for client code to
leak memory.

Bring back FeatureResult {#FeatureCollectioncleanup-BringbackFeatureResult}
========================

In the spirit of [Bring Back FeatureCollection](Bring-Back-FeatureCollection) here is our
last minuet 2.7.x request to complete the journey; formally recognise that FeatureCollection is not
a java.util.Collection and turf Iterator access (and other concepts that mirror in memory storage).

Remove the CollectionListener {#FeatureCollectioncleanup-RemovetheCollectionListener}
-----------------------------

First up is the add/remove listeners; a recent code review shows that they are only implemented by
the new JDBCNG FeatureCollection (because justin is apparently very responsible). Due to everyone
else not being responsible we can safely remove these since no client code could of depended on
being sent an event.



<span style="text-decoration: line-through;">addListener(CollectionListener)</span>\
<span style="text-decoration: line-through;">removeListener(CollectionListener)</span>



Note: These listeners have been deprecated as part of  [Clean up
FeatureEvents](http://docs.codehaus.org/display/GEOTOOLS/Clean+up+FeatureEvents) since this proposal
was written.

DefaultFeatureCollection {#FeatureCollectioncleanup-DefaultFeatureCollection}
------------------------

**FeatureCollections.newCollection**

Currently FeatureCollections.newCollection returns a SimpleFeatureCollection. Many code examples
populate this feature collection using the add method.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
SimpleFeatureCollection collection = FeatureCollections.newCollection();
collection.add( feature ); // <-- WILL NOT WORK!
```



The most expidient fix is to create a new DefaultFeatureCollection directly (this is the
implementation returned by newCollection() above).



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
DefaultFeatureCollection collection = new DefaultFeatureCollection();
collection.add( feature );
```



DefaultFeatureCollection is a FeatureCollection that implements java.util.Collection . This is the
current migration path for those wishing to have an in memory collection.

**DataUtilities.collection**

Asking for your feature collection to be "loaded" into a FeatureCollection is the currently
documented way of avoiding all this streaming nonsense and loading your data into memory.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
SimpleFeatureCollection collection = DataUtilities.collection( featureCollection );
```



If we find a lot of users go on to call **add** we can change the DataUtilities.collection methods
to explicitly return a DefaultFeatureCollectionOption.

**Alternatives**

We may also wish to consider a different implementation for DefaultFeatureCollection:

-   MemoryFeatureCollection and TreeSetFeatureCollection are copies of DefaultFeatureCollection
-   ListFeatureCollection - is newer and does not protect against duplicates, but may be faster in
    day to day use?
-   SpatialIndexFeatureCollection - cannot be modified once made; not a suitable replacement

Remove Iterator Methods {#FeatureCollectioncleanup-RemoveIteratorMethods}
-----------------------

The following methods cover the care and feeding of Iterators:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
  void close(FeatureIterator<SimpleFeature>)
  Iterator<SimpleFeature> iterator()
  void close(Iterator<SimpleFeature>);
  void purge()
```



We are removing the close(FeatureIterator) method as well as it already has a serviceable
FeatureIterator.close() method (the method was only provided to ease transition to FeatureIterator).

Remove Collection Methods {#FeatureCollectioncleanup-RemoveCollectionMethods}
-------------------------

The following methods are used to update and modify the contents of an in memory Collection and do
not fit with the "Prepaired Statement" model of a FeatureCollection.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
  // modification of in memory feature collections
  // (recommend using featuresource instead)
  boolean add(SimpleFeature)
  boolean addAll(Collection<? extends SimpleFeature>)
  boolean addAll(FeatureCollection<? extends SimpleFeatureType, ? extends SimpleFeature>)
  boolean clear()
  boolean remove(Object)
  boolean removeAll(Collection<?>)
  boolean retainAll(Collection<?>)
```



getSchema and getDescriptor() {#FeatureCollectioncleanup-getSchemaandgetDescriptor()}
-----------------------------

This is a long standing hole in the API, proposal written in response to questions from Ben:
[FeatureCollection Descriptor for
FeatureMembers](FeatureCollection-Descriptor-for-FeatureMembers)

It sounds like this is just an additional method:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
   AttributeDescriptor getDescriptor();
   FeatureType getSchema();
```



Consider making the API consistent with a getType() method? Does not seem worth the bother.

Tasks:

-   Added in GeoTools 9.0.x

FeatureCollection {#FeatureCollectioncleanup-FeatureCollection}
-----------------

Here is what SimpleFeatureCollection looks like after the change:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface SimpleFeatureCollection extends FeatureCollection<SimpleFeatureType,SimpleFeature> {
  // feature access - close when done!
  SimpleFeatureIterator features();

  // feature access with out the loop
  void accepts(FeatureVisitor, ProgressListener);

  // metadata
  String getID();
  SimpleFeatureType getSchema();
  AttributeDescriptor getDescriptor(); // pending prosal

  // sub query
  SimpleFeatureCollection subCollection(Filter);
  SimpleFeatureCollection sort(SortBy);
  boolean contains(Object);
  boolean containsAll(Collection<?>);

  // summary information
  ReferencedEnvelope getBounds();
  boolean isEmpty();
  int size();

  // convert to array
  Object[] toArray();
  <O> O[] toArray(O[]);
}
```



Points raised during discussion:

-   toArray methods are there on the off chance the implementation can provide a quick
    implementation? Is this another good intension? Probably. Could be replaced with a DataUtilities
    method
-   subCollection & sort functionality have been covered by Query these days; and could be removed.\
    Alternative: subCollection( Query ) would be more useful. 
-   contains and containsAll are interesting; would almost expect look up by FeatureId instead
-   getID() is left from a time when FeatureCollection implemented Feature; it is still used when
    encoding
-   getDescriptor is technically accurate; however we are used to working with FeatureType
-   isEmpty() earns its keep; size() == 0 is not a replacement as you need to count the whole set
-   with that in mind containsAll falls into the same idea; how to prevent a multi pass operation
-   accepts earns its keep for [Jody Garnett](http://docs.codehaus.org/display/~jive),\
    [Andrea Aime](http://docs.codehaus.org/display/~aaime) wants the javadocs cleaned up so it is
    obvious that the feature being visited is a Flyweight (ie the same object with just the values
    changing inside each time)
-   Minimal baseline: minimum that is functional (if we want more we need to justify it):



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface SimpleFeatureCollection extends FeatureCollection<SimpleFeatureType,SimpleFeature> {
  SimpleFeatureIterator features();
  String getID();
  SimpleFeatureType getSchema();
  ReferencedEnvelope getBounds();
  boolean isEmpty();
  int size();
}
```



DataUtilities  {#FeatureCollectioncleanup-DataUtilities}
--------------

During the review process many additional utility methods were added to DataUtilities in order to
ensure all FeatureCollections handled things in a similar fashion.

Specific changes to functionality:

-   visit( FeatureVisitor, Progress ) now throws an IOException in the case of problems, rather then
    just reporting via the supplied progress

<div>

Here are the new DataUtilities methods:


<div>

 



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
DataUtilities.visit( FeatureCollection, FeatureVisitor, ProgerssListener )
DataUtilities.bounds( FeatureCollection ) <-- already existed
DataUtilities.bounds( FeatureIterator ) 
DataUtilities.count( FeatureCollection ) 
DataUtilities.count( FeatureIterator ) 
DataUtilities.close( Iterator )
DataUtilities.first( SimpleFeatureCollection ): SimpleFeature
DataUtilities.first( FeatureCollection<?,F> ): F
DataUtilities.list( FeatureCollection<?,F> ): List<F>  // Already existed 
DataUtilities.list( FeatureCollection<?,F>, int ): List<F>
DataUtilities.iterator( FeatureIterator ): Iterator // also Closable 
DataUtilities.collectionCast( FeatureCollection ): Collection 
```



FeatureCollection Implementations {#FeatureCollectioncleanup-FeatureCollectionImplementations}
---------------------------------

Base FeatureCollection classes available for extending:

-   **AbstractFeatureCollection** - requires an **openIterator** method and attempts to track all
    the outstanding iterators and clean up after them with a **purge** method.
-   **BaseFeatureCollection / BaseSimpleFeatureCollection** - requires a **features() **method, all
    other methods are implemented by calling features(), recommend supply **size()**
    and **bounds()** methods.\
    -   ****ProcessingCollection / SimpleProcessingCollection ****-
        requires**** **features()**, **getBounds()**, **size()**, and **buildTargetFeatureType()\
        **
-   **DecoratingFeatureCollection** / **DecoratingSimpleFeatureCollection **- each method calls
    through to an internal delegate FeatureCollection
-   **AdaptorFeatureCollection - ** copy of AbstractFeatureCollection used as a base class by uDig
    (should replace with BaseFeatureCollection )
-   **DataFeatureCollection** - requires a **reader()** method and implementation of
    **FeatureReader**, also **getSchema()**, **getBounds()**, **getCount()** and **collection()**

Working FetaureCollection implementations for day to day use in your own code:

-   ****DefaultFeatureCollection**** - uses a TreeSet sorted by FeatureId internally 
-   **ListFeatureCollection**
-   **SpatialIndexFeatureCollection**
-   **TreeSetFeatureCollection**

Implementation specific FeatureCollection classes:

-   **MemoryFeatureCollection** - used internally by MemoryDataStore storing Features in a TreeSet
    sorted by FeatureId
-   **SubFeatureCollection **- uses a Filter to reduce the number of features returned\
    -   **SubFeatureList - **tries to implement SortBy using a List\<FeatureId\> with determined
        order
-   **ContentFeatureCollection - **delegates most work to ContentFeatureSource for the win
-   **DefaultVersionedFeatureCollection** - does not appear complete
-   **SimpleFeatureCollectionBridge **- wraps a FeatureCollection\<SimpleFeatureType,SimpleFeature\>
    up as a SimpleFeatureCollection


Status {#FeatureCollectioncleanup-Status}
======

This proposal is the subject of a grass roots revolution on the geotools-devel list; indeed the
revolution is on going and will not be televised.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +0
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +0
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +0
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#FeatureCollectioncleanup-Tasks}
-----

1.  ![(tick)](images/icons/emoticons/check.png) JG: Deprecate methods for 8.0 release\
    -   ![(tick)](images/icons/emoticons/check.png) FeatureCollection Deprecate Collection methods
    -   ![(tick)](images/icons/emoticons/check.png) FeatureCollection Deprecate CollectionListener
        (and methods)
    -   ![(tick)](images/icons/emoticons/check.png) FeatureCollection Deprecate FeatureCollection
        Iterator methods

2.  JG: Changes for 9.0 master\
    -   ![(tick)](images/icons/emoticons/check.png) FeatureCollection Remove Collection methods
    -   ![(tick)](images/icons/emoticons/check.png) FeatureCollection Remove CollectionListener (and
        methods)
    -   ![(tick)](images/icons/emoticons/check.png) FeatureCollection Remove FeatureCollection
        Iterator methods
    -   ![(tick)](images/icons/emoticons/check.png) Deprecate FeatureCollections factory

3.  Fix support classes (![(warning)](images/icons/emoticons/warning.png) used to mark anything that
    did not go smoothly)\
    -   ![(tick)](images/icons/emoticons/check.png) DataFeatureCollection remains based on
        FeatureReader
    -   ![(tick)](images/icons/emoticons/check.png) AbstractFeatureCollection will remain based on
        iteartor()\
        -   ForceCoordinateSystemFeatureResults
        -   MemoryFeatureCollection
        -   ReprojectFeatureResults
        -   TransformFeatureCollection
    -   ![(tick)](images/icons/emoticons/check.png) BaseFeatureCollection created to be based on
        features()\
        -   ![(tick)](images/icons/emoticons/check.png) SubCollection migrated to
            BaseFeatureCollection
        -   ![(tick)](images/icons/emoticons/check.png) SortFeatureList migrated to
            BaseFeatureCollection
    -   AdaptorFeatureCollection - base class used by uDig
    -   ![(tick)](images/icons/emoticons/check.png)ContentFeatureCollection
    -   DecoratingSimpleFeatureCollection\
        -   ![(tick)](images/icons/emoticons/check.png)FilteringSimpleFeatureCollection: migrated to
            FilteringFeatureIterator (from FilteringIterator)
        -   ![(tick)](images/icons/emoticons/check.png)MaxSimpleFeatureCollection: migrated to
            MaxFeaturesSimpleFeatureIterator (from MaxFeaturesIterator)
        -   ![(tick)](images/icons/emoticons/check.png) ReprojectingFeatureCollection: migrated to
            ReprojectingFeatureIterator (from ReprojectingIterator)
        -   ![(tick)](images/icons/emoticons/check.png) ReTypingFeatureCollection: migrated to
            ReTypingFeatureIterator (from ReTypingIterator)
    -   ![(tick)](images/icons/emoticons/check.png)DefaultFeatureCollection - remains based on
        TreeSet\
        -   GMLFeatureCollection: subclass of DefaultFeatureCollection
        -   ![(tick)](images/icons/emoticons/check.png) MemoryFeatureCollection: copy of
            DefaultFeatureCollection
        -   ![(warning)](images/icons/emoticons/warning.png) TreeSetFeatureCollection: copy of
            DefaultFeatureCollection changed to no longer implement Collection
    -   ![(tick)](images/icons/emoticons/check.png) DefaultVersionedFeatureCollection: add is now
        protected and use during init to populate the collection
    -   ![(warning)](images/icons/emoticons/warning.png) <span
        style="color: rgb(0,0,0);">PropertyValueCollection - this is not a FeatureCollection it was
        being used to return Collection\<Attribute\> I have changed it to return a Feature
        (containing the expected Attribute) but cannot untangle the Encoder well enough to make the
        test pass.</span>

4.  Fix geotools modules (notes on any thing interesting, also check commit logs)\
    -   ![(tick)](images/icons/emoticons/check.png) In general pretty smooth transition
    -   ![(warning)](images/icons/emoticons/warning.png) app-schema makes "dangerous" use of feature
        collection support classes (that internally assume SimpleFeature)
    -   ![(warning)](images/icons/emoticons/warning.png) StreamingRenderer required code duplication
        to handle Collection.iterator() and FeatureCollection.features()
    -   ![(tick)](images/icons/emoticons/check.png) Many cases where try/finally was used to ensure
        featureIterator.close() was called
    -   ![(warning)](images/icons/emoticons/warning.png) PropertyValueCollection and
        ValueCollectionTypeBindingTest is broken as is conflicted between FeatureCollection and
        Collection\<Attribute\>\
        -   ![(tick)](images/icons/emoticons/check.png) Thanks to Justin for redoing the EMF
            bindings to support a Collection\<Attribute\> so this could be handled

5.  Documentation - see Documentation Changes below 
6.  Integration party\
    1.  ![(tick)](images/icons/emoticons/check.png) JG: Stage work on
        branch: <https://github.com/geotools/geotools/tree/featurecollection_cleanup>
    2.  ![(tick)](images/icons/emoticons/check.png) JG: Submit pull
        request: <https://github.com/geotools/geotools/pull/44>
    3.  ![(tick)](images/icons/emoticons/check.png) JG: deploy 9.0-M0-SNAPSHOT as a migration target
    4.  ![(tick)](images/icons/emoticons/check.png) JD: GeoServer pull
        request: <https://github.com/geoserver/geoserver/pull/61>
    5.  ![(tick)](images/icons/emoticons/check.png) JG: uDig pull
        request: <https://github.com/uDig/udig-platform/pull/161>

Documentation Changes {#FeatureCollectioncleanup-DocumentationChanges}
---------------------

The following documentation needs to be updated:

-   ![(tick)](images/icons/emoticons/check.png) Fix up
    the [upgrade](http://docs.geotools.org/latest/userguide/welcome/upgrade.html) instructions
-   ![(tick)](images/icons/emoticons/check.png) Update [feature
    tutorial](http://docs.geotools.org/latest/userguide/tutorial/feature/csv2shp.html) to use
    ListFeatureCollection (to preserve order)
-   ![(tick)](images/icons/emoticons/check.png) Update [feature collection
    examples](http://docs.geotools.org/latest/userguide/library/main/collection.html#performance-options)

Upgrade Instructions {#FeatureCollectioncleanup-UpgradeInstructions}
--------------------

<div>

These examples are taken
from [upgrade.rst](http://docs.geotools.org/latest/userguide/welcome/upgrade.html) (included in the
pull request).


<div>

1.  add( Feature )\
    -   Use DefaultFeatureCollection so Collection.add( feature ) is visible
    -   Change FeatureCollections.newCollection() → new DefaultFeatureCollection() 

2.  FeatureCollection.close( Iterator )\
    -   Preferred: use FeatureIterator.close()
    -   Use: ((Closeable)iterator).close()

3.  Handy FeatureCollections that implement java.util.Collection\
    -   ListFeatureCollection (delegates to List)
    -   DefaultFeatureCollection (the original based on a TreeSet sorted by FeatureId)\
        -   MemoryFeatureCollection (a copy of DefaultFeatureCollection for use by MemoryDataStore)



### FeatureCollection Add {#FeatureCollectioncleanup-FeatureCollectionAdd}

With the FeatureCollection.add method being removed, you will need to use an explicit instance that
supports adding content.

BEFORE:


 



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
SimpleFeatureCollection features = FeatureCollections.newCollection();

for( SimpleFeature feature : list ){
   features.add( feature );
}
```



 


AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
DefaultFeatureCollection features = new DefaultFeatureCollection();
for( SimpleFeature feature : list ){
   features.add( feature );
}
```



ALTERNATE (will throw exception if FeatureColleciton does not implement java.util.Collection )



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Collection<SimpleFeature> collection = DataUtilities.collectionCast( featureCollection );
collection.addAll( list );
```



ALTERNATE DETAIL:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
SimpleFeatureCollection features = FeatureCollections.newCollection();
if( features instanceof Collection ){
    Collection<SimpleFeature> collection = (Collection) features;
    collection.addAll( list );
}
else {
    throw new IllegalStateException("FeatureCollections configured with immutbale implementation");
}
```



 



### FeatureCollection Iterator {#FeatureCollectioncleanup-FeatureCollectionIterator}

The deprecated FeatureCollection.iterator() method is no longer available, please use
FeatureCollection.features() as shown below.

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Iterator i=featureCollection.iterator();
try {
    while( i.hasNext(); ){
       SimpleFeature feature = i.next();
       ...
    }
}
finally {
    featureCollection.close( i );
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
FeatureIterator i=featureCollection.features();
try {
     while( i.hasNext(); ){
         SimpleFeature feature = i.next();
         ...
     }
}
finally {
     i.close();
}
```



JAVA7 (using try-with-resource):



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
try ( FeatureIterator i=featureCollection.features()){
    while( i.hasNext() ){
         SimpleFeature feature = i.next();
         ...
    }
}
```



 



### FeatureCollection close method {#FeatureCollectioncleanup-FeatureCollectionclosemethod}

We have made FeatureCollection implement closable (for Java 7 try-with-resource compatibility). This
also provides an excellent replacement for FeatureCollection.close( Iterator ).

For other code that relied on FeatureCollection.close( Iterator ) to clean up after things, please
make sure your Iterator implements **Closeable**.

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Iterator iterator = collection.iterator();
try {
   ...
} finally {
    if (collection instanceof SimpleFeatureCollection) {
        ((SimpleFeatureCollection) collection).close(iterator);
    }
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Iterator iterator = collection.iterator();
try {
   ...
} finally {
   DataUtilities.close( iterator, collection );
}
```



DETAIL:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Iterator iterator = collection.iterator();
try {
   ...
} finally {
    if (iterator instanceof Closeable) {
        try {
           ((Closeable)iterator).close();
        }
        catch( IOException e){
            Logger log = Logger.getLogger( collection.getClass().getPackage().toString() );
            log.log(Level.FINE, e.getMessage(), e );
        }
    }
}
```



JAVA7: using try-with-resource syntax for iterators that implement Closeable



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
try ( FeatureIterator i=featureCollection.features()){
    ...
}
```







