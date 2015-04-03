

Motivation:

Map metadata from ISO-19139 to existing classes

Contact:

[Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux), [Cédric
Briançon](http://docs.codehaus.org/display/~cedricbr)

Tracker:

TBD

Attachment:

[jaxb-metadata.xml](attachments/65732610/75038727.xml) (example of marshalled XML)


Description {#JAXBannotations-Description}
-----------

Java objects can be binded to XML using annotations. Many frameworks exist and JAXB is one of them.
The traditional approach was to keep `org.geotools.metadata` as plain JavaBeans implementations
without annotations, and let peoples generate their own annotated classes in separated modules.
Those annotated classes are typically generated automatically from XSD using some processor - JAXB
among others can do that. However like every automatically generated code, the result are plain
containers with no intelligence in the sense of no method doing non-trivial tasks related to GIS. It
is possible to modify the generated classes afterward, but adding intelligence in the generated
classes duplicate the core library.

Our proposal is to annotate the existing metadata classes with JAXB, providing that:

-   Those annotations do not add any dependency to the distributed JARs, neither for Java 5 or Java
    6 users.
-   Those annotations do not imply any API change. More specifically `Collection<SomeInterface>`
    stay unchanged - the metadata module must continue to work with arbitrary interfaces. This is
    possible through the definition of
    [XmlAdapter](http://java.sun.com/javase/6/docs/api/javax/xml/bind/annotation/adapters/XmlAdapter.html).
-   Those annotations must map to ISO 19139 compliant XML - no custom XML.

The first point is possible since JAXB 2.0 is bundled with Java 6 (we will suggest later an approach
for Java 5 users). JAXB is the result of [JSR-222](http://jcp.org/en/jsr/detail?id=222) with the
participation of *Sun Microsystems*, *IBM*, *Oracle*, *Novell*, *BEA* and others, so it is as close
to a standard as possible in Java world. We would not support dependencies toward external
frameworks like Hibernate or XStream in core GeoTools library, but JAXB is special because of its
inclusion in the JDK.

### Why JAXB annotations {#JAXBannotations-WhyJAXBannotations}

-   JAXB is a JCP standard, bundled in JDK 6 and supported (according JSR-222 member list) by Sun,
    IBM, *etc.* Because of its status, JAXB is expected to be more "well known" than other
    frameworks.
-   JAXB doesn't introduce any dependencies in distributed JARs. Every Java 6 users have JAXB 2.0
    out of the box. JAXB is "special" in this regard compared to Hibernate, XStream, *etc*.
-   Using JAXB doesn't exclude usage of other frameworks. JAXB annotations are invisible in the
    Javadoc since they are not declared as `@Documented`, so users who don't care will even not
    notice that they are there.
-   If we don't add JAXB annotations ourself, users wanting them in their own
    `org.geotools.metadata` subclasses will have to edit and rebuild GeoTools themself, since they
    would need to add `@XmlTransient` on all super-classes.
-   Users wanting JAXB in a separated set of classes (probably generating them from XSD using JAXB
    processor) while get a lot of duplication. If they want to implement GeoAPI interfaces,
    significant hand-work would be required anyway.
-   The hand-written `org.geotools.metadata` classes offer more flexibility than generated classes.
    They also contains additional functionalities, like `contains(point)` methods. Those methods
    could be added to generated classes, but doing so duplicate the GeoTools core library. It still
    doable for metadata classes, but would be more difficult for referencing classes.
-   Annotations keep XML binding close to the code. The advantage is similar to javadoc comments
    which keep documentation close to the code, and thus increase the chance that the
    binding/documentation is updated in case of code change.
-   Annotations allow usage of *Annotation Processing Tools* (APT), which may open interresting
    perspectives in the future. A short term APT could be to compare XML binding against the UML
    names declared in GeoAPI interfaces.

### Inconvenient {#JAXBannotations-Inconvenient}

-   Increase the metadata JAR size for Java 6 users, since the class files are expanded with
    annotations. Adapters also introduce new non-public classes (invisible to users).
-   Introduce yet an other XML technology in GeoTools.

Java 5 users {#JAXBannotations-Java5users}
------------

We will configure the build in such a way that Java 5 users will not be affected. First, we will
create a new module in the `org.geotools.maven` group, which will be used **at compile time only**.
This module will contains a copy of JAXB annotations we use, except that their retention policy will
be changed as below:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
@Retention(RetentionPolicy.SOURCE)
```



According Javadoc: "*Annotations are to be discarded by the compiler*". The results for Java 5 build
will be as if no annotation have been declared.

The metadata module will depends on this temporary `gt2-mock-jaxb` module with
`<scope>provided</scope>`, which implies that this dependency is used for compilation only and do
not appears in distributed JAR. Other modules will not inherit this dependency.

Java 6 users {#JAXBannotations-Java6users}
------------

Everything described in the previous section do **not** apply to Java 6 users. The `gt2-mock-jaxb`
module is never declared for Java 6 users, and the metadata classes are compiled with the
annotations bundled in the JDK.

Status {#JAXBannotations-Status}
------

This proposal was voted on; added to the 2.5.x series - and then withdrawn due to build issues with
Java 5 vs Java 6.

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) (waiting for email vote)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Community support:

-   [Gabriel Roldán](http://docs.codehaus.org/display/~groldan) +1

Tasks {#JAXBannotations-Tasks}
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


[Cédric Briançon](http://docs.codehaus.org/display/~cedricbr) will be doing the following work:

1.  ![(tick)](images/icons/emoticons/check.png) Add a `build/maven` (or `build/mock`, or other name
    to be determined) module for allowing Java 5 users to get annotation erased.
2.  ![(tick)](images/icons/emoticons/check.png) Updated `modules/library/metadata/pom.xml` with Java
    5 and Java 6 profiles.
3.  ![(tick)](images/icons/emoticons/check.png) Add adapters in `org.geotools.resources.jaxb` or
    some other package invisible to users.
4.  ![(tick)](images/icons/emoticons/check.png) Add annotations to the Metadata implementations.
5.  ![(tick)](images/icons/emoticons/check.png) User document page for the metadata module showing
    how to generate an XML document.
6.  ![(tick)](images/icons/emoticons/check.png) User document page for the metadata module showing
    how to parse an XML document

Progression state {#JAXBannotations-Progressionstate}
-----------------

Proposal completed; and withdrawn since the build was not stable between Java 6 and Java 5 JAXB
differences.

API Change {#JAXBannotations-APIChange}
==========

The API change consists of the addition of annotations only; as such the functionality of the code
has not changed but the information you can determine using reflection has changed. This information
is used by jaxb when marshalling and unmarshalling.

Only implementations are annotated.

BEFORE {#JAXBannotations-BEFORE}
------



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public class CitationImpl extends MetadataEntity implements Citation {
...
    /**
     * Returns the name by which the cited resource is known.
     */
    public InternationalString getTitle() {
        return title;
    }

    /**
     * Set the name by which the cited resource is known.
     */
    public synchronized void setTitle(final InternationalString newValue) {
        checkWritePermission();
        title = newValue;
    }
...
}
```



AFTER {#JAXBannotations-AFTER}
-----



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
@XmlType(propOrder={"title", ...})
@XmlRootElement(name = "CI_Citation")
public class CitationImpl extends MetadataEntity implements Citation {
...
    /**
     * Returns the name by which the cited resource is known.
     */
    @XmlElement(name = "title", required = true, namespace = "http://www.isotc211.org/2005/gmd")
    public InternationalString getTitle() {
        return title;
    }

    /**
     * Set the name by which the cited resource is known.
     */
    public synchronized void setTitle(final InternationalString newValue) {
        checkWritePermission();
        title = newValue;
    }
...
}
```






Attachments: {#attachments .pageSectionTitle}
------------



![](images/icons/bullet_blue.gif) [jaxb-metadata.xml](attachments/65732610/75038727.xml) (text/xml)\





