

Motivation:

Be consistent about parsing.

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-1200>
Tagline:

lexify this (bad object pun)


This page represents the **current** plan; for discussion please check the tracker link above.

Description {#ProvideParsersinaconsistentfashion-Description}
-----------

We have both some text parsing (CQL and WKT) and XML parsing (filter, gml) incoming. This proposal
outlines how we can be consistent in terms of package structure.

-   CQL - Catalogue Query Language - currently an unsupported module
-   XML - Extensible Markup Language - we are forced to run our own parser due to scaling issues
-   WKT - Well Known Text - we already support CRS definition, we need one for Parsing Geometry

How can we be consistent:

1.  Make a "default" useful parser available as a utility class
    -   CQL
    -   CRS.parseWKT
    -   JTS.parseWKT
    -   Spatial.parseWKT (should be method compatible with JTS utility class)

2.  Hide details in a parser package (that casual users do not need to import)
3.  Be consistent with package names (not sure how to handle version differences)
    -   org.geotools.filter.text.cql2 - parser code for CQL
    -   org.geotools.geometry.text.wkt - parser code for WKT
    -   org.geotools.filter.xml.filter1\_0 - filter 1.0 bindings (requires gml2)
    -   org.geotools.filter.xml.filter1\_1 - Filter 1.1 bindings (requires gml3)
    -   org.geotools.geometry.xml.gml2 - geometry bindings for latest GML2
    -   org.geotools.geometry.xml.gml3 - geometry bindings for latest GML3



**package names for the gory details**



Of the format org.geotools.SUBJECT.PARSER.SPECIFICATION:

-   SUBJECT - is the **output** being produced (ie style, geometry, referencing, feature, filter,
    etc...)
-   PARSER - is the kind of "input" being considered (ie text or xml )
-   SPECIFICATION - (optional) if you need to get more specific on the kind of "input" you can quote
    the specification here.

Please note this is for the gory details **only**; your users should not have to import anything
from these packages. You may be stuck making some of the content public (especially for XML
callbacks) - but none of your example/user code should be forced into an import.




<span class="aui-icon icon-problem">Icon</span>

Module breakdown of xml binding plugins is not in scope - we would need a seperate proposal.



#### Status {#ProvideParsersinaconsistentfashion-Status}





Voting in process - closes April 2nd.

Discussed on the email list and in a weekly IRC meeting ( [2007/03/19/IRC Meeting - 19 March
2007](/pages/createpage.action?spaceKey=GEOTOOLS&title=2007%2F03%2F19%2FIRC+Meeting+-+19+March+2007&linkCreation=true&fromPageId=74717)).

Votes are currently being collected:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Chris Holmes](http://docs.codehaus.org/display/~cholmes)
-   Ian Turton
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   Martin Desruisseaux
-   [Richard Gould](http://docs.codehaus.org/display/~rgould) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

It would be nice to have this approved this week so the work can be in the release\
 this month.




<span class="error">dynamictasklist: task list macros declared inside wiki-markup macros are not
supported</span>






#### Resources {#ProvideParsersinaconsistentfashion-Resources}







 
[File](/display/GEOTOOLS/Provide+Parsers+in+a+consistent+fashion?sortBy=name&sortOrder=ascending)
<span
class="propersortedby $sortOrder">[Modified](/display/GEOTOOLS/Provide+Parsers+in+a+consistent+fashion?sortBy=date&sortOrder=descending)</span>





No files shared here yet.




<span>Drag and drop to upload or browse for files</span> ![](images/icons/wait.gif)

Upload file



File description






<div>









Tasks {#ProvideParsersinaconsistentfashion-Tasks}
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


A target release is also provided for each milestone.


Milestone 1

2.4-M1

 

 

![(tick)](images/icons/emoticons/check.png)

Move cql to library

 

![(tick)](images/icons/emoticons/check.png)

Added org.geotools.geometry.WKTParser

 

 

 

 

![(tick)](images/icons/emoticons/check.png)

test and release

 

![(tick)](images/icons/emoticons/check.png)

update documentation

Milestone 2

2.5-M1

 

 

 

 

 

 

 

 

 

 

 

 

test and release

 

 

update documentation

Milestone 3

2.5.0

 

 

 

verify user documentation

 

 

include in release


API Changes {#ProvideParsersinaconsistentfashion-APIChanges}
-----------

#### BEFORE {#ProvideParsersinaconsistentfashion-BEFORE}

This change introduces new API:



**Example.java**



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public void exampleMethod( ... ){
     Point point = primitiveFactory.createPoint( 32.0, 32.0 );
}
```



#### AFTER {#ProvideParsersinaconsistentfashion-AFTER}



**Example.java**



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
import org.geotools.geometry.iso.Spatial;

// holds the WKT parser but is not needed by client code
// import org.geotools.geometry.text.wkt 

/**
 * Note geometryFactory includes CRS information already
 */
public void exampleMethod( ... ){
    Spatial spatial = new Spatial( geometryFactory, primitiveFactory, positionFactory );
    Point = (Point) Spatial.parseWKT( "POINT 32 32" );
}
```



Documentation Changes {#ProvideParsersinaconsistentfashion-DocumentationChanges}
---------------------

Website:

-   Update [Upgrade to 2.4](Upgrade-to-2.4) instructions (if xml parsing packages are
    changed)

Developers Guide:

-   Update description package convention to describe how additional parsers can be added.

User Guide:

-   CQL examples look great!
-   CRS examples needed
-   Spatial examples needed

User Manual:

-   Check with Acuster to see if demo can be updated

Issue Tracker:

-   Close jira when completed




