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
   
   * Update Stroke Interface - deprecate float[] references, and add new methods
   * Update StyleFactory - deprecate float[] array method and add Expression method
   * Update StyleBuilder - existing float[] array methods can generate a Literal expression
   
2. Verify with test case
   
   * Add additional methods, existing float[] methods should still work

3. Update documentation
   
   * The [upgrade](http://docs.geotools.org/latest/userguide/welcome/upgrade.html) before and after examples are important here.
   * The [Symbology Encoding](http://docs.geotools.org/latest/userguide/library/opengis/se.html) page and [style tutorial](http://docs.geotools.org/latest/userguide/tutorial/map/style.html)

4. Release API change in GeoTools 14.0

3. Remove deprecated code from master after 14-RC is created.
   
   * StyleBuilder can retain existing float[] methods allowing many clients to remain unmodified


# API Change

Public API methods that expected the parameter:

* float[] dashArray

will now expect the parameter:

* Expression dashArray

This change will affect public methods of this classes:

* library/opengis/src/main/java/org/opengis/style/Stroke.java
* library/opengis/src/main/java/org/opengis/style/StyleFactory.java
* library/api/src/main/java/org/geotools/styling/Stroke.java
* library/api/src/main/java/org/geotools/styling/StyleFactory.java
* library/main/src/main/java/org/geotools/styling/StrokeImpl.java
* library/main/src/main/java/org/geotools/styling/AbstractStyleFactory.java
* library/main/src/main/java/org/geotools/styling/StyleFactoryImpl.java
* library/main/src/main/java/org/geotools/styling/StyleFactoryImpl2.java 
* extension/brewer/src/main/java/org/geotools/styling/builder/StrokeBuilder.java

The method lineDash of class: 

* library/main/src/main/java/org/geotools/styling/SLD.java

currently is:

* public static float[] lineDash(LineSymbolizer symbolizer) { ... }

now it will return the dasharray represented as a string:

* public static String lineDash(LineSymbolizer symbolizer) { ... }