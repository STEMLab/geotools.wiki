* Contact: [Nuno Oliveira](https://github.com/nmco)
* Tracker: https://osgeo-org.atlassian.net/browse/GEOT-3776
* Tagline: stroke-dasharray as an expression
* Pull request: https://github.com/geotools/geotools/pull/933

# Description

Allow SLD stroke-dasharray property to support expressions.

Approach used is similar to how Symbolizer was extended to support PropertyName.

The interface [org.opengis.style.Stroke](https://github.com/geotools/geotools/blob/master/modules/library/opengis/src/main/java/org/opengis/style/Stroke.java) provides a float[] (and is only useful when all the expressions are literals):

```
package org.opengis.style;
public interface Stroke {
    ...
    @XmlParameter("stroke-dasharray")
    float[] getDashArray();
    ...
}
```

GeoTools [org.geotools.styling.Stroke](https://github.com/geotools/geotools/blob/master/modules/library/api/src/main/java/org/geotools/styling/Stroke.java) interface provides access to a List<Expressions> for dash array.

```
package org.geotools.styling;
public interface Stroke extends org.opengis.style.Stroke {
    /** Shortcut to retrieve dash array in the case where all expressions are literal numbers */
    float[] getDashArray();

    /** Shortcut to define dash array using literal numbers */
    void setDashArray(float[] dashArray);
    
    /** Sequence defining dash array pattern as a series of floats.
     * <p>
     * The first number gives the length in pixels of the dash to draw, the
     * second gives the amount of space to leave, and this pattern repeats.<br>
     * If an odd number of values is given, then the pattern is expanded by
     * repeating it twice to give an even number of values.
     */
    List<Expression> dashArray();
}
```


References:

* [geotools-devel email discussion](http://osgeo-org.1560.x6.nabble.com/SLD-Stroke-Dasharray-Property-td5083512.html)

# Status

Choose one of:

* [x] Under Discussion
* [ ] In Progress
* [ ] Completed
* [ ] Rejected,
* [ ] Deferred

Voting:

* Andrea Aime
* Ben Caradoc-Davies
* Christian Mueller
* Ian Turton
* Justin Deoliveira
* Jody Garnett +1
* Simone Giannecchini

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

Will now expect the parameter:

* List<Expression> dashArray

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

## SLD

The method lineDash of class: 

* library/main/src/main/java/org/geotools/styling/SLD.java

Currently is:
````
public static float[] lineDash(LineSymbolizer symbolizer) { ... }
````

Now it will return the dasharray represented as a string:

````
public static List<Expression> lineDash(LineSymbolizer symbolizer) { ... }
````