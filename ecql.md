

Motivation:

CQL is limitied to its specification; we need a text format for filter and expression

Contact:

[Jody Garnett](http://docs.codehaus.org/display/~jive) [Mauricio
Pazos](http://docs.codehaus.org/display/~mauricio.pazos)

Tracker:

<http://jira.codehaus.org/browse/GEOT-1666>

Tagline:

We need a text format for filter and expression


This page represents the **current** plan; for discussion please check the tracker link above.

**Contents:**


-   [Description](#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Description)
-   [Status](#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Status)
-   [Tasks](#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Tasks)
-   [Debate](#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Debate)
-   [API Changes](#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-APIChanges)
    -   [Facade Class](#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-FacadeClass)
-   [Documentation Changes](#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-DocumentationChanges)
-   [Resources](#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Resources)


Description {#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Description}
-----------

The CQL format has a couple of limitations we need to break free of:

-   propertyName OP expression
-   there is no support for FeatureId filters

This proposal will create a new query language (called TXT) that looks like CQL but offers support
for the above two ideas. We would call it WKT but since we are making up is is not yet known.

Status {#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Status}
------

Voting in progress:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) (+1)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) (+1)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) (+1)
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) (+1)

Tasks {#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Tasks}
-----

*This section is used to make sure your proposal is complete (did you remember documentation?) and
has enough paid or volunteer time lined up to be a success*


 

no progress

![(tick)](images/icons/emoticons/check.png)

done

![(error)](images/icons/emoticons/error.png)

impeded

![(warning)](images/icons/emoticons/warning.png)

lack mandate/funds/time

![(question)](images/icons/emoticons/help_16.png)

volunteer needed



status

description

Release

![(tick)](images/icons/emoticons/check.png)

Define the BNF for TXT based on the CQL origional (see [TXT Language
Analysis](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis))

2.6.0

![(tick)](images/icons/emoticons/check.png)

Code refactoring in CQLCopiler class to separate the generated parser from filter builder logic

2.6.0

![(tick)](images/icons/emoticons/check.png)

Create a TXT facade class that is method compatible with CQL

2.6.0

![(tick)](images/icons/emoticons/check.png)

[Develop **ID
predicate**](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis#TXTLanguageAnalysis-IdPredicate)

2.6.0

![(tick)](images/icons/emoticons/check.png)

[Develop **Comparison
predicate**](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis#TXTLanguageAnalysis-Comparisons)

2.6.0

![(tick)](images/icons/emoticons/check.png)

[Develop **Between
predicate**](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis#TXTLanguageAnalysis-Between)

2.6.0

![(tick)](images/icons/emoticons/check.png)

[Develop **Null
predicate**](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis#TXTLanguageAnalysis-Null)

2.6.0

![(tick)](images/icons/emoticons/check.png)

[Develop **IN
predicate**](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis#TXTLanguageAnalysis-INpredicate)

2.6.0

![(tick)](images/icons/emoticons/check.png)

[Develop **LIKE Text Pattern
predicate**](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis#TXTLanguageAnalysis-LIKETextPattern)

2.6.0

![(tick)](images/icons/emoticons/check.png)

[Develop **Spatial Predicate
Functions**](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis#TXTLanguageAnalysis-SpatialPredicatesFunctions)

2.6.0

![(tick)](images/icons/emoticons/check.png)

Update the user guide to present TXT as a non standard option.

2.6.0

![(tick)](images/icons/emoticons/check.png)

Replace TXT by ECQL (src and docs).

2.6.0

 

[Develop **Spatial Relation
Predicates**](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis#TXTLanguageAnalysis-SpatialRelationPredicate)

2.6.1


Debate {#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Debate}
------

We are looking for a better name for the new language

Now: TXT

Options:

-   ECQL: Andrea, Mauricio, Matthias
-   CQL+: Jody
-   TXTQL: Adrian


Name

![(plus)](images/icons/emoticons/add.png)

![(minus)](images/icons/emoticons/forbidden.png)

TXT

the user can easily see the context

TXT is a file format with a big history

ECQL

All OGC CQL statements are valid in the new language; It is clear for the users that they only need
to learn the new language features; maintains the reference to CQL the original language

could be prone to error: only a letter ("E") of difference to distinguish the context

CQL+

idem ECQL

need to be url-escaped in a GET request

TXTQL

the user can easily see the context

hard to pronounce


Conclusion: it will be ECQL (thanks everybody)

API Changes {#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-APIChanges}
-----------

#### Facade Class {#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-FacadeClass}



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
class ECQL {
    Expression toExpression( String );
    Expression toExpression( String, FilterFactory );
    Filter toFilter( String );
    Filter toFilter( String, FilterFactory );
    List<Filter> toFilterList(String);
    List<Filter> toFilterList(String,FilterFactory);
}
```



Documentation Changes {#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-DocumentationChanges}
---------------------

*list the pages affected by this proposal*

-   [CQL Parser](http://docs.codehaus.org/display/GEOTOOLS/CQL+Parser) from the [Module
    matrix](http://docs.codehaus.org/display/GEOTOOLS/Module+Matrix) page
-   [Home](http://docs.codehaus.org/display/GEOTDOC/Home)
-   [TXT Language Analysis](http://docs.codehaus.org/display/GEOTOOLS/TXT+Language+Analysis)

Resources {#ExtentionofCQLtomatchabilitiesofFilter(ECQL)-Resources}
---------







 
[File](/pages/viewpage.action?pageId=117899407&sortBy=name&sortOrder=ascending)
<span
class="propersortedby $sortOrder">[Modified](/pages/viewpage.action?pageId=117899407&sortBy=date&sortOrder=descending)</span>





No files shared here yet.




<span>Drag and drop to upload or browse for files</span> ![](images/icons/wait.gif)

Upload file



File description






<div>





Children:








