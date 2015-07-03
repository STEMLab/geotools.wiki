* Contact: [Nuno Oliveira](https://github.com/nmco)
* Tracker: https://osgeo-org.atlassian.net/browse/GEOT-3776
* Tagline: stroke-dasharray as an expression

# Description

Allow SLD stroke-dasharray property to support expressions.

References:

* [geotools-devel email discussion](http://osgeo-org.1560.x6.nabble.com/SLD-Stroke-Dasharray-Property-td5083512.html)

# Status

This proposal is under construction.

Voting has not started yet.

# Tasks

1. Update implementation
2. Verify with test case
3. Remove deprecated code

# API Change

Public API methods that expected the parameter:

* float[] dashArray

will now expect the parameter:

* Expression dashArray

This change will affect public methods of this classes:

* modules/library/opengis/src/main/java/org/opengis/style/Stroke.java
* modules/library/opengis/src/main/java/org/opengis/style/StyleFactory.java

* modules/library/api/src/main/java/org/geotools/styling/Stroke.java
* modules/library/api/src/main/java/org/geotools/styling/StyleFactory.java

* modules/library/main/src/main/java/org/geotools/styling/StrokeImpl.java
* modules/library/main/src/main/java/org/geotools/styling/AbstractStyleFactory.java
* modules/library/main/src/main/java/org/geotools/styling/StyleFactoryImpl.java
* modules/library/main/src/main/java/org/geotools/styling/StyleFactoryImpl2.java 

* modules/extension/brewer/src/main/java/org/geotools/styling/builder/StrokeBuilder.java

The method lineDash of class: 

* modules/library/main/src/main/java/org/geotools/styling/SLD.java

currently is:

* public static float[] lineDash(LineSymbolizer symbolizer) { ... }

now it will return the dasharray represented as a string:

* public static String lineDash(LineSymbolizer symbolizer) { ... }