

Contact:

[Jody Garnett](https://github.com/jodygarnett)

Tracker:

<https://jira.codehaus.org/browse/GEOT-4191>
Tagline:

try-with-resource







-   [Description](#Java7try-with-resourcecompatibility-Description)
-   [Status](#Java7try-with-resourcecompatibility-Status)
-   [Tasks](#Java7try-with-resourcecompatibility-Tasks)
-   [API Changes](#Java7try-with-resourcecompatibility-APIChanges)
    -   [FeatureIterator](#Java7try-with-resourcecompatibility-FeatureIterator)
    -   [FeatureReader](#Java7try-with-resourcecompatibility-FeatureReader)
    -   [FeatureWriter](#Java7try-with-resourcecompatibility-FeatureWriter)




Children:





Description {#Java7try-with-resourcecompatibility-Description}
===========

<span style="color: rgb(0,0,0);">Reading the Java 7 planned try-with-resource syntax I am convinced
that supporting the Closable interface is necessary change for GeoTools 9.x.</span>

Reading:<span style="color: rgb(0,0,0);"> </span>

-   [The try-with-resources Statement (Java
    Tutorials)](http://docs.oracle.com/javase/tutorial/essential/exceptions/tryResourceClose.html)
-   [Eclipse Juno try-with-resources
    statement](http://help.eclipse.org/juno/index.jsp?topic=%2Forg.eclipse.jdt.doc.user%2FwhatsNew%2FJava7news%2Fwhats-new-java-7.html)

Status {#Java7try-with-resourcecompatibility-Status}
======

This proposal is shaping up, ask question on the email list or vote below:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies)
-   [Christian Mueller](https://github.com/mcrmcr) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](https://github.com/jodygarnett) +1
-   [Simone Giannecchini](https://github.com/simboss)

Tasks {#Java7try-with-resourcecompatibility-Tasks}
=====


 

no progress

:white_check_mark:

done

:no_entry:

impeded

:warning:

lack mandate/funds/time

:negative_squared_cross_mark:

volunteer needed


1.  :white_check_mark: Coordinate API Change (above patches should be
    tested / applied together)
2.  Implement Closable\
    -   :white_check_mark: FeatureIterator
    -   :white_check_mark: FeatureReader
    -   :white_check_mark: FeatureWriter

3.  :white_check_mark: A lot of this work got rolled into the
    FeatureCollection clean up
4.  Warn / Patch downstream applications (Combined with FeatureCollection cleanup)\
    1.  :white_check_mark: Patch for GeoServer
    2.  :warning: Patch for uDig (patch ready held up waiting
        for 1.3.3 release)

5.  Check the code examples in user guide\
    -   [:white_check_mark: Feature
        Collection](http://docs.geotools.org/latest/userguide/library/main/collection.html) try-with-resource
        code example
    -   [:white_check_mark: Geometry CRS
        Tutorial](http://docs.geotools.org/latest/userguide/tutorial/geometry/geometrycrs.html)
    -   [:white_check_mark: Query
        Tutorial](http://docs.geotools.org/latest/userguide/tutorial/filter/query.html)

API Changes {#Java7try-with-resourcecompatibility-APIChanges}
===========

FeatureIterator {#Java7try-with-resourcecompatibility-FeatureIterator}
---------------

BEFORE:



```java
public interface FeatureIterator<F extends Feature> {
    public boolean hasNext();
    public F next() throws java.util.NoSuchElementException;
    public void close();
}
```



AFTER:



```java
import java.lang.Closable;
public interface FeatureIterator<F extends Feature> extends Closable {
    public boolean hasNext();
    public F next() throws java.util.NoSuchElementException;
    public void close() throws IOException;
}
```



FeatureReader {#Java7try-with-resourcecompatibility-FeatureReader style="margin-left: 0.0px;"}
-------------

BEFORE:



```java
public interface FeatureReader<T extends FeatureType, F extends Feature> {
    T getFeatureType();
    F next() throws IOException, IllegalArgumentException, NoSuchElementException;
    boolean hasNext() throws IOException;
    void close() throws IOException;
}
```



AFTER:



```java
import java.lang.Closable;
public interface FeatureReader<T extends FeatureType, F extends Feature> extends Closable {
    T getFeatureType();
    F next() throws IOException, IllegalArgumentException, NoSuchElementException;
    boolean hasNext() throws IOException;
    void close() throws IOException;
}
```



FeatureWriter {#Java7try-with-resourcecompatibility-FeatureWriter style="margin-left: 0.0px;"}
-------------

BEFORE:



```java
public interface FeatureWriter<T extends FeatureType, F extends Feature> {
    T getFeatureType();
    F next() throws IOException;
    void remove() throws IOException;
    void write() throws IOException;
    boolean hasNext() throws IOException;
    void close() throws IOException;
}
```



AFTER:



```java
import java.lang.Closable;
public interface FeatureWriter<T extends FeatureType, F extends Feature> extends Closable {
    T getFeatureType();
    F next() throws IOException;
    void remove() throws IOException;
    void write() throws IOException;
    boolean hasNext() throws IOException;
    void close() throws IOException;
}
```






