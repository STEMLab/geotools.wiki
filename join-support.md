

Contact:

[Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)

Tracker:

<http://jira.codehaus.org/browse/GEOT-3657>
Tagline:

Adding joins to query api







-   [Description](#JoinSupport-Description)
    -   [Join Model](#JoinSupport-JoinModel)
    -   [Returned Feature Schema](#JoinSupport-ReturnedFeatureSchema)
-   [Status](#JoinSupport-Status)
-   [Tasks](#JoinSupport-Tasks)
-   [API Changes](#JoinSupport-APIChanges)
    -   [Join](#JoinSupport-Join)
    -   [Query](#JoinSupport-Query)
    -   [QueryCapabilities](#JoinSupport-QueryCapabilities)
    -   [Documentation Changes](#JoinSupport-DocumentationChanges)




Children:





Description {#JoinSupport-Description}
===========

Joins are a powerful construct for analyzing relationships among datasets. In the geo domain it gets
even more interesting because you can start to join on spatial relationships like contains and
intersects. The semantics of join in this context is that of an [SQL
join](http://en.wikipedia.org/wiki/Join_(SQL)).

The current Query interface only supports queries against a single dataset or feature type. The
latest version of WFS, 2.0, adds support for joins to the WFS protocol. The GeoTools query api
historically has been driven in part by requirements of WFS. Joins are the latest addition.

This proposal is to enhance the existing Query api to support joins.

Join Model {#JoinSupport-JoinModel}
----------

A join query consists of a single query object, like in a non join query, and multiple join objects.
A join object exists for each additional feature type in the join, referred to here as a "joined
feature type". The query refers to the "primary feature type".

![](attachments/211976301/212140085.png)

Each join specifies the condition on which to join the primary feature type to each joined feature
type. This condition is specified by a "join filter". This filter can be a standard binary
comparison operator like `PropertyIsEqualTo`, or a spatial operator like `Intersects` or `Contains`.
Or a combination specified with a binary logic operator like `And` or `Or`.

Most often a comparison filter is composed of a `PropertyName` specifying a feature type attribute,
and a `Literal` or `Function` specifying a value to compare the attribute to. However for a join
filter the comparison must consist of two `PropertyName` instances. One `PropertyName` references
the primary feature type, and the other references the joined feature type.

To illustrate further with an example consider the following feature types:

![](attachments/211976301/212140086.png)

We want to perform a query that tells us what points of interest (poi's) are located within our
favourite park. In SQL this would be accomplished with a SQL statement like:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
SELECT a.name, a.type FROM POI a, Park b
 WHERE st_contains(b.geom, a.location)
   AND b.name = 'Callaway Park'
```



In our query/join model the above looks like:

![](attachments/211976301/212140088.png)

In code the above would look like:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
FilterFactory ff = ...;

Query query = new Query("POI");

Join join = new Join("Park", ff.contains(ff.property("geom"), ff.property("location")));
join.setFilter(ff.equal(ff.property("name"), ff.literal("Callaway Park")));
query.getJoins().add(join);
```



The above code snippet creates two filters. The first is the join filter that specifies the join
condition, in this case containment specifying that we want poi's that are contained in a park. The
second filter is a regular filter set on the join itself and specifies that we only want to consider
a particular park. This second filter is identical in nature to `Query.getFilter` except for that it
works against the joined feature type, and not the primary feature type.

Let's consider a more complex query. Let's say we want to find a park that has a lake in it, but
does not contain any tourist attractions. The following code implements this query with two joins.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Query query = new Query("Park");

//lake join
Join join1 = new Join("Lake", ff.contains(ff.property("geom"), ff.property("l.geom"));
join1.setAlias("l");
query.getJoins().add(join1);

//poi join
Join join2 = new Join("POI", ff.disjoint(ff.property("geom"), ff.property("location")));
join2.setFilter(ff.notEquals(ff.property("type"), ff.literal("tourism"));
query.getJoins().add(join2);
```



The above join illustrates the use of an "alias". Both the Park and Lake feature types contain an
attribute named "geom". That makes any comparison between the two ambiguous. Therefore we must use
an alias for the joined feature type and use it to qualify the property name in the join filter.

Returned Feature Schema {#JoinSupport-ReturnedFeatureSchema}
-----------------------

The response to a join query are features with the following structure. The feature contains all the
selected attributes from the primary feature types, and additional attributes for each joined
feature type. The name of a joined feature type attribute is the joined feature type name, or if an
alias is used the attribute name is the same as the alias.

For example, in the first query above returned features would have the following schema:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
POI(location:Point, name:String, type: String, Park: SimpleFeature)
```



The second query returns:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
Park(geom:Polygon, name:String, l:SimpleFeature, POI:SimpleFeature)
```



Status {#JoinSupport-Status}
======

This proposal is completed.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime): +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies)
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at): +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive): +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive): +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#JoinSupport-Tasks}
=====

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


1.  API changed based on BEFORE / AFTER
2.  Update default implementation
3.  Update wiki (both module matrix and upgrade to to 2.5 pages) |
4.  Remove deprecated code from GeoTools project
5.  Update the user guide
6.  Update or provided sample code in demo
7.  review user documentation

API Changes {#JoinSupport-APIChanges}
===========

Join {#JoinSupport-Join}
----

A new
[Join](https://github.com/jdeolive/geotools/blob/joins/modules/library/api/src/main/java/org/geotools/data/Join.java)
class is added.

Query {#JoinSupport-Query}
-----

The `Query` class is modified with a list of `Join`.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public class Query {

  ...

  List<Join> getJoins();

}
```



QueryCapabilities {#JoinSupport-QueryCapabilities}
-----------------

The `QueryCapabilities` class is modified with a new method `isJoiningSupports()`.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public class QueryCapabilities {

  ...

  boolean isJoiningSupported();

}
```



Documentation Changes {#JoinSupport-DocumentationChanges}
---------------------

*list the pages effected by this proposal*

-   [gt-api query examples](http://docs.geotools.org/latest/userguide/library/opengis/filter.html)
    updated to reflect api change




Attachments: {#attachments .pageSectionTitle}
------------



![](images/icons/bullet_blue.gif) [model.png](attachments/211976301/212140085.png) (image/png)\
 ![](images/icons/bullet_blue.gif) [types.png](attachments/211976301/212140086.png) (image/png)\
 ![](images/icons/bullet_blue.gif) [join1.png](attachments/211976301/212140088.png) (image/png)\





