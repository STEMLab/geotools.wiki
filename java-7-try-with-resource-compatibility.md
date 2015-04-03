

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive)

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
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#Java7try-with-resourcecompatibility-Tasks}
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


1.  ![(tick)](images/icons/emoticons/check.png) Coordinate API Change (above patches should be
    tested / applied together)
2.  Implement Closable\
    -   ![(tick)](images/icons/emoticons/check.png) FeatureIterator
    -   ![(tick)](images/icons/emoticons/check.png) FeatureReader
    -   ![(tick)](images/icons/emoticons/check.png) FeatureWriter

3.  ![(tick)](images/icons/emoticons/check.png) A lot of this work got rolled into the
    FeatureCollection clean up
4.  Warn / Patch downstream applications (Combined with FeatureCollection cleanup)\
    1.  ![(tick)](images/icons/emoticons/check.png) Patch for GeoServer
    2.  ![(warning)](images/icons/emoticons/warning.png) Patch for uDig (patch ready held up waiting
        for 1.3.3 release)

5.  Check the code examples in user guide\
    -   [![(tick)](images/icons/emoticons/check.png) Feature
        Collection](http://docs.geotools.org/latest/userguide/library/main/collection.html) try-with-resource
        code example
    -   [![(tick)](images/icons/emoticons/check.png) Geometry CRS
        Tutorial](http://docs.geotools.org/latest/userguide/tutorial/geometry/geometrycrs.html)
    -   [![(tick)](images/icons/emoticons/check.png) Query
        Tutorial](http://docs.geotools.org/latest/userguide/tutorial/filter/query.html)

API Changes {#Java7try-with-resourcecompatibility-APIChanges}
===========

FeatureIterator {#Java7try-with-resourcecompatibility-FeatureIterator}
---------------

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface FeatureIterator<F extends Feature> {
    public boolean hasNext();
    public F next() throws java.util.NoSuchElementException;
    public void close();
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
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



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface FeatureReader<T extends FeatureType, F extends Feature> {
    T getFeatureType();
    F next() throws IOException, IllegalArgumentException, NoSuchElementException;
    boolean hasNext() throws IOException;
    void close() throws IOException;
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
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



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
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



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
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






