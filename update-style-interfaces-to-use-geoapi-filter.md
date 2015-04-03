

Motivation:

Avoid deprecated messages using Style interfaces

Contact:

Jesse Eichar

Tracker:

 

Tagline:

Keeping stylish


This page represents the **current** plan; for discussion please check the tracker link above.

Description {#UpdateStyleInterfacestouseGeoAPIFilter-Description}
-----------

Avoid deprecated messages

-   "Style" interfaces still use org.geotools.filter.Filter ..
-   There is an existing bug report about removing all use of geotools Filter

#### Status {#UpdateStyleInterfacestouseGeoAPIFilter-Status}





This proposal is in response to an email from Jessie. We would like the uDig code to be deprecation
free (it serves as a very valuable test of GeoTools API stability if and only if it is possible to
do everything without using deprecated code).

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Chris Holmes](http://docs.codehaus.org/display/~cholmes) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0




<span class="error">dynamictasklist: task list macros declared inside wiki-markup macros are not
supported</span>






API Changes {#UpdateStyleInterfacestouseGeoAPIFilter-APIChanges}
-----------

#### BEFORE {#UpdateStyleInterfacestouseGeoAPIFilter-BEFORE}

This change effects imports; also a good chance to remove old FactoryFinder code where it is used to
create literals etc...



**AnchorPoint.java**



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
import org.opengis.filter.expression.Expression;
interface AnchorPoint {
    ...
    void setAnchorPointX(Expression x);
    Expression getAnchorPointX();
    ...
}
```



#### AFTER {#UpdateStyleInterfacestouseGeoAPIFilter-AFTER}



**AnchorPoint.java**



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
import org.opengis.filter.expression.Expression;
interface AnchorPoint {
    void setAnchorPointX(Expression x);
    Expression getAnchorPointX();
    ...
}
```



This is also a good chance to make sure the FilterFactoryFinder calls are removed:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interface AnchorPoint {
    private static final java.util.logging.Logger LOGGER = java.util.logging.Logger
        .getLogger("org.geotools.core");
    private FilterFactory filterFactory;
    private Expression anchorPointX = null;
    private Expression anchorPointY = null;

    public AnchorPointImpl() {
        this( CommonFactoryFinder.getFilterFactory( GeoTools.getDefaultHints() ) );
    }
    /**
     * Creates a new instance of DefaultAnchorPoint
     */
    public AnchorPointImpl( FilterFactory filterFactory ) {
        this.filterFactory = filterFactory; 
        try {
            anchorPointX = filterFactory.literal( 0.0 );
            anchorPointY = filterFactory.literal( 0.5 );
        } catch (org.geotools.filter.IllegalFilterException ife) {
            LOGGER.severe("Failed to build defaultAnchorPoint: " + ife);
        }
    }
}
```



#### Effected Documentation {#UpdateStyleInterfacestouseGeoAPIFilter-EffectedDocumentation}

The follow documentation pages were revised:

-   [FilterVisitor Examples](http://docs.codehaus.org/display/GEOTDOC/FilterVisitor+Examples)




