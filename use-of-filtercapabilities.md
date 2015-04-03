

Motivation:

Make use of FilterCapabilitiesImpl

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-1637>
Tagline:

what filters are available?


This page represents the **current** plan; for discussion please check the tracker link above.

Motivation {#UseofFilterCapabilities-Motivation}
----------

Some parts of migrating to opengis Filter are done; this is one aspect of the move that has not yet
been addressed.

-   opengis **FilterCapabilities** does not have any knowledge of **Filter** interfaces; it is
    slightly higher level in places (reporting back concepts like hasSimpleArithmatic) and slightly
    lower level in others (reporting back what kind of geometry operands are supported)
-   Our SQL generation code uses a deprecated <span
    style="text-decoration: line-through;">FilterCapabilities</span> data structure built around a
    mask of deprecated <span style="text-decoration: line-through;">FilterTypes</span> constants.
-   We have an **FilterCapabilitiesImpl** for the opengis **FilterCapabilities** data structure; but
    it is not used yet
-   There is no sane way to map between the names used by **FilterCapabilities** Operation entries
    (like "NullCheck") and GeoAPI Filter interfaces such as **PropertyIsNull**)
-   opengis **Function** does not report on the number of parameters; that is the responsibility of
    the filter capabilities data structure **FunctionName**. Code is currently downcasting to the
    deprecated <span style="text-decoration: line-through;">FunctionExpression</span> in order to
    get at this information.
-   opengis **FilterCapabilities** tracks function name and argument count; but gives no indication
    what the arguments are for.

For reference:


+----------------------------------------------------+----------------------------------------------------+
| [FilterCapabilities](http://geoapi.sourceforge.net | GeoAPI Javadocs                                    |
| /snapshot/javadoc/org/opengis/filter/capability/Fi |                                                    |
| lterCapabilities.html)                             |                                                    |
+----------------------------------------------------+----------------------------------------------------+
| [filterCapabilitiesExample.xml](attachments/398458 | Example filter capabilities XML file               |
| 90/40599554.xml)                                   |                                                    |
+----------------------------------------------------+----------------------------------------------------+


Description {#UseofFilterCapabilities-Description}
-----------

The proposal is to have a **Capabilities** wrapper / builder around a opengis **FilterCapabilities**
data structure. This proposal only covers creating the utility class; hooking this up to FilterToSQL
is another matter.

The idea is to easily switch back and forth between operator names and Filter interface classes
(since the mapping is too scary for anyone to remember). As long as we need this class we can make
the methods line up with the old <span
style="text-decoration: line-through;">FilterCapabilities</span> class (to help people migrate).



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Capabilities capabilities = new Capabilities( filterCapabilities );
capabilities.addType( Beyond.class ); // add to SpatialCapabilities
capabilities.addType( PropertyIsEqualTo.class ); // add to ScalarCapabilities
capabilities.addName( "NullCheck" ); // will enable PropertyIsNull use
capabilities.addName( "MUL" ); // will enable hasSimpleArithmatic
capabilities.addName( "random" ); // a function returning a random number
capabilities.addName( "Length", 1 ); // single argument function
capabilities.addName( "toDegrees", "radians" ); // single argument function
capabilities.addName( "length", "expression" );

if( capabilities.fullySupports( filter ) ){
    // encode as SQL
}

Capabilities capabilities2 = new Capabilities();

capabilities2.addAll( capabilities );
capabilities2.addAll( Capabilities.LOGICAL ); // Capabilities.LOGICAL is a FilterCapabilities
```



#### OUT OF SCOPE {#UseofFilterCapabilities-OUTOFSCOPE}

Above we are defining some methods and classes constants to match the old <span
style="text-decoration: line-through;">FilterCapabilities</span> class, we could go even further
make everything method and field compatible but that would waste our time:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
capabilities2.addType( Capabilities.LIKE );    // Capabiities.LIKE is now PropertyIsLike.class
```



#### Status {#UseofFilterCapabilities-Status}

This proposal has been accepted as the voting period has now ended.

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +0
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) 0 (as a consequence of starting without
    the voting process)
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux) +0
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#UseofFilterCapabilities-Tasks}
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


1.  ![(tick)](images/icons/emoticons/check.png) Write a Capabilities wrapper around
    FilterCapabilties data structure to perform tests in a method compatible way with the old <span
    style="text-decoration: line-through;">FilterCapabilities</span> class
2.  ![(tick)](images/icons/emoticons/check.png) Make FilterCapabilitiesImpl data structure mutable
    so Capabilities wrapper can build it up as needed
3.  ![(tick)](images/icons/emoticons/check.png) Add static NAME fields to the GeoAPI interfaces we
    are trying to map between; even if just to minimize cut and paste mistakes
4.  ![(tick)](images/icons/emoticons/check.png) Change FilterCapabilities data structure to use
    Collection (so we can use a Set behind the scenes)
5.  ![(tick)](images/icons/emoticons/check.png) Change Operator interfaces to implement equals and
    hashCode based on getName()
6.  Add FunctionFinder.getFilterCapabilities()
7.  ![(tick)](images/icons/emoticons/check.png) Add Function.getArgumentNames() to GeoAPI
8.  Migrate **FilterToSQLSDE** to use new data structure; as an example
9.  Create Capabilities and FitlerCapabiities user documentation
10. Suffer a performance review from Andrea - and probably introduce HashMaps rather than HashSets
    to make lookup faster

API Changes {#UseofFilterCapabilities-APIChanges}
-----------

Create a Capabilities wrapper around FilterCapabilities capturing the mapping from Filter interfaces
to Operation.getName().\
 Where possible make this method comptible with the old <span
style="text-decoration: line-through;">FilterCapabilities</span> class.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
import org.opengis.filter.capabilities.FilterCapabilties;
public class Capabilities {
    public Capabilities( FilterCapabilities contents );
    FilterCapabilitiesImpl getContents();

    addType(Class);
    supports(Filter);
    fullySupports(Filter);
    fullySupports(Expression);
    addAll( Capabilities );
    addAll( FilterCapabilities );

    .. add additional methods as needed..

    addName(String);
    addName(String, int);
    addName(String, String...);
    toOperationName(Filter);
    toOperationName(Class);
}
```



#### Add NAME constants to non abstract GeoAPI Filer interfaces {#UseofFilterCapabilities-AddNAMEconstantstononabstractGeoAPIFilerinterfaces}

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
@XmlElement("PropertyIsNull")
public interface PropertyIsNull extends Filter {
    Expression getExpression();
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
@XmlElement("PropertyIsNull") // XML Element from filter.xsd
public interface PropertyIsNull extends Filter {
    /** Operator name used to check FilterCapabilities */
    public static String NAME = "NullCheck"; // XML Element from capabilities.xsd
    Expression getExpression();
}
```



[Adrian Custer](http://docs.codehaus.org/display/~acuster) asked about the difference here:

-   "PropertyIsNull" is from filter.xsd from which we get our Fitler interfaces
-   "NullCheck" is from filterCapabilities.xsd from which we get our Operators (describing what
    filters are allowed).

#### Ask Operator to be a data object {#UseofFilterCapabilities-AskOperatortobeadataobject}

The interface **Operator** is part of the filterCapabilities.xsd based data structures.

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface Operator { 
    String getName();
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface Operator { 
    String getName();
    public boolean equals(Object obj);
    public int hashCode();
}
```



#### Make FilterCapabilitiesImpl mutable {#UseofFilterCapabilities-MakeFilterCapabilitiesImplmutable}

Change the FilterCapabilitiesImpl classes to be mutable, with both a copy constructor and an addAll
method for use when combining several FilterCapabilities data structures into one.

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public class FilterCapabilitiesImpl implements FilterCapabilities {
    public FilterCapabilitiesImpl();
    FilterCapabilitiesImpl( String, ScalarCapabilities, SpatialCapabilities, IdCapabilities);
   
    getVersion();
    IdCapabilitiesImpl getIdCapabilities();
    ScalarCapabilitiesImpl getScalarCapabilities();
    SpatialCapabilitiesImpl getSpatialCapabilities()
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public class FilterCapabilitiesImpl implements FilterCapabilities {
    public FilterCapabilitiesImpl();
    FilterCapabilitiesImpl( String, ScalarCapabilities, SpatialCapabilities, IdCapabilities);
    FilterCapabilitiesImpl( FilterCapabilities );
   
    setVersion(String);
    getVersion();

    setId(IdCapabilities );
    IdCapabilitiesImpl getIdCapabilities();

    setScalar(ScalarCapabilities);
    ScalarCapabilitiesImpl getScalarCapabilities();

    setSpatial(SpatialCapabilities)
    SpatialCapabilitiesImpl getSpatialCapabilities()

    addAll(FilterCapabilities);
}
```



#### Add Optional getArgumentNames() to FunctionName: {#UseofFilterCapabilities-AddOptionalgetArgumentNames()toFunctionName:}

This is an UNRELATED CHANGE THAT WAS FUN (and will let me write a query builder).\
 BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface FunctionName extends Operator {
    int getArgumentCount();
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface FunctionName extends Operator {
    int getArgumentCount();
    List<String> getArgumentNames(); // may be null if unknown
}
```



#### Access Functions data structure from FuntionFinder {#UseofFilterCapabilities-AccessFunctionsdatastructurefromFuntionFinder}

The interface **Functions** is part of the filterCapabilities.xsd based data structures.

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
class FunctionFinder {
   FunctionFinder(Hints)
   Function findFunction(String);
   Function findFunction(String, List);
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
class FunctionFinder {
   FunctionFinder(Hints)
   Function findFunction(String);
   Function findFunction(String, List);
   Functions getFunctions();
```



Documentation Changes {#UseofFilterCapabilities-DocumentationChanges}
---------------------

-   Create a Page for FilterCapabilities
-   Create a Page for FilterToSQL




Attachments: {#attachments .pageSectionTitle}
------------



![](images/icons/bullet_blue.gif) [filterCapabilitiesExample.xml](attachments/39845890/40599555.xml)
(text/xml)\
 ![](images/icons/bullet_blue.gif)
[filterCapabilitiesExample.xml](attachments/39845890/40599554.xml) (text/xml)\





