

Motivation:

Supporting the new xml parser

Contact:

[Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-XXXX>
Tagline:


This page represents the **current** plan; for discussion please check the tracker link above.

Description {#XML-XSDToSupported-Description}
-----------

Moving the new xml parser from unsupported to supported. All the xml modules meet the following
criteria for supported modules:


![(tick)](images/icons/emoticons/check.png)

Visibility

Used extensively as part of wfs 1.1 support for GeoServer

![(tick)](images/icons/emoticons/check.png)

IP Check

![(tick)](images/icons/emoticons/check.png)

Test Coverage

![(tick)](images/icons/emoticons/check.png)

User Documentation

[GEOTDOC:05 XML Parsing and
Encoding](/pages/createpage.action?spaceKey=GEOTOOLS&title=XML+Parsing+and+Encoding&linkCreation=true&fromPageId=3867207)


The proposal involves finding a home in supported space for the following unsupported modules. The
proposed moves are:

-   unsupported/xml-xsd ==\> library/xml \*\*
-   unsupported/xml-gml2 ==\> extension/xml/gml2
-   unsupported/xml-gml3 ==\> extension/xml/gml3
-   unsupported/xml-sld ==\> extension/xml/sld
-   unsupported/xml-filter ==\> extension/xml/filter

\*\* Involves lumping in xml-xsd with the current xml module

#### Status {#XML-XSDToSupported-Status}





This proposal is under construction.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive)
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)




<span class="error">dynamictasklist: task list macros declared inside wiki-markup macros are not
supported</span>






#### Resources {#XML-XSDToSupported-Resources}







 
[File](/display/GEOTOOLS/XML-XSD+To+Supported?sortBy=name&sortOrder=ascending)
<span
class="propersortedby $sortOrder">[Modified](/display/GEOTOOLS/XML-XSD+To+Supported?sortBy=date&sortOrder=descending)</span>





No files shared here yet.




<span>Drag and drop to upload or browse for files</span> ![](images/icons/wait.gif)

Upload file



File description






<div>









Tasks {#XML-XSDToSupported-Tasks}
-----

The

API Changes {#XML-XSDToSupported-APIChanges}
-----------

No api changes

Documentation Changes {#XML-XSDToSupported-DocumentationChanges}
---------------------

No documentation changes




