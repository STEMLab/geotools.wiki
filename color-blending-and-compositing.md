

Contact:

Andrea Aime

Tracker:

<http://jira.codehaus.org/browse/GEOT-4958>
Tagline:

Compositing and blending







-   [Description](#Colorblendingandcompositing-Description)
    -   [Exposing blending and compositing in
        SLD ](#Colorblendingandcompositing-ExposingblendingandcompositinginSLD)
    -   [Exposing blending and compositing in
        CSS](#Colorblendingandcompositing-ExposingblendingandcompositinginCSS)
    -   [Implementing the new blending Composite
        objects](#Colorblendingandcompositing-ImplementingthenewblendingCompositeobjects)
-   [Tasks](#Colorblendingandcompositing-Tasks)
-   [API Changes](#Colorblendingandcompositing-APIChanges)
    -   [Filter](#Colorblendingandcompositing-Filter)
    -   [Documentation Changes](#Colorblendingandcompositing-DocumentationChanges)




Children:





Description {#Colorblendingandcompositing-Description}
===========

<span style="color: rgb(0,0,0);">This technical proposal discusses the addition of **color
compositing and color blending** in GeoTools/GeoServer map rendering capabilities to get results
similar to Mapnik own color compositing, in other words, to support the well known SVG color
compositing and blending abilities. </span><span style="color: rgb(0,0,0);">References:</span>

-   <span>Mapnik: </span>[<span
    style="color: rgb(17,85,204);text-decoration: underline;">https://github.com/mapnik/mapnik/wiki/Compositing</span>](https://github.com/mapnik/mapnik/wiki/Compositing)

-   <span>SVG: </span>[<span
    style="color: rgb(17,85,204);text-decoration: underline;">http://www.w3.org/TR/compositing-1/</span>](http://www.w3.org/TR/compositing-1/)

<span style="color: rgb(0,0,0);">We will use the SVG nomenclature to name the operations. </span>

<span style="color: rgb(0,0,0);">The
</span>**[compositing](http://www.w3.org/TR/compositing-1/#porterduffcompositingoperators)**<span
style="color: rgb(0,0,0);"> operations that will be supported are the following (within parenthesis,
the equivalent Mapnik name):</span>

-   <span>copy (src)</span>

-   <span>destination (dst)</span>

-   <span>source-over (src-over)</span>

-   <span>destination-over (dst-over)</span>

-   <span>source-in (src-in)</span>

-   <span>destination-in (dst-in)</span>

-   <span>source-out (src-out)</span>

-   <span>destination-out (dst-out)</span>

-   <span>source-atop (src-atop)</span>

-   <span>destination-atop (dst-atop)</span>

-   <span>xor (xor)</span>

<span style="color: rgb(0,0,0);">All of the above operations are also known as [Porter-Duff
composites](http://www.w3.org/TR/compositing-1/#porterduffcompositingoperators) and are already
available in Java2D by the AlphaComposite class, but they need to exposed in SLD and properly
applied by the rendering engine.</span>

<div>

<span style="color: rgb(0,0,0);">\
</span>


<div>

<span
style="color: rgb(0,0,0);">The** **[**blending**](http://www.w3.org/TR/compositing-1/#blending)operations
that will be supported are the following:</span>


-   <span>multiply</span>

-   <span>screen</span>

-   <span>overlay</span>

-   <span>darken</span>

-   <span>lighten</span>

-   <span>color-dodge</span>

-   <span>color-burn</span>

-   <span>hard-light</span>

-   <span>soft-light</span>

-   <span>difference</span>

-   <span>exclusion</span>

-   <span>hue</span>

-   <span>saturation</span>

-   <span>color</span>

-   <span>luminosity</span><span style="color: rgb(0,0,0);"> </span>

<div>

<span style="color: rgb(0,0,0);">None of the above operators is available in Java2D, so they need to
be first implemented as new Java2D Composite objects, and then exposed in SLD and properly applied
by the rendering engine. Since this implementations will be pure java it is expected to be slower
than the color compositing operations.</span>

<span style="color: rgb(0,0,0);"><span style="color: rgb(0,0,0);"> </span></span>
<div>

<span style="color: rgb(0,0,0);">\
</span>


<div>

<span style="color: rgb(0,0,0);"><span><span style="color: rgb(0,0,0);">The two lists above leave
out some Mapnik operators that are not maching the SVG specification, and will not be implemented at
the moment: plus, minus, contrast, invert, invert-rgb, grain-merge, grain-extract,
value</span></span></span>



<span style="color: rgb(0,0,0);">Exposing blending and compositing in SLD</span><span style="color: rgb(0,0,0);"> </span> {#Colorblendingandcompositing-ExposingblendingandcompositinginSLD}
-------------------------------------------------------------------------------------------------------------------------

<span style="color: rgb(0,0,0);">At the SLD level the compositing operation will be exposed either
as a symbolizer level operation, or as a FeatureTypeStyle level operation, the first one will act
only while painting specific symbolizers, the second one while merging inner featuer type styles
with the already painted image.</span>

<span style="color: rgb(0,0,0);">At the single symbolizer level it is somehow tempting to play
against the existing CSS properties and add a "fill-composite" or "stroke-composite", however, this
would be limiting, as it could not apply to external graphics and rasters. Instead, we propose to
add compositing/blending as a single vendor option:</span>

    <FeatureTypeStyle>

        <Rule>

          ...

          <PolygonSymbolizer>

             ....

             <VendorParameter name=”composite”>multiply</CssParameter>

         </PolygonSymbolizer>  

      </Rule>

    <FeatureTypeStyle>

<span style="color: rgb(0,0,0);"> </span>

<span style="color: rgb(0,0,0);">For the sake of simplicity and to align to other software
practictes, a single "composite" tag will be used for both compositing and blending.</span>

<span style="color: rgb(0,0,0);">In order to specify how to composite/blend full layers instead a
new \<VendorOption\> tag at the end of the FeatureTypeStyle, with the same usage and semantic as the
symbolizer specific one.</span>

    <FeatureTypeStyle>

        <Rule>

        ...

        </Rule>

        <VendorParameter name=”composite”>multiply</CssParameter>

    </FeatureTypeStyle>  

<span style="color: rgb(0,0,0);">Exposing blending and compositing in CSS</span> {#Colorblendingandcompositing-ExposingblendingandcompositinginCSS}
--------------------------------------------------------------------------------

<span style="color: rgb(0,0,0);">The gt-css CSS syntax will be extended to support compositing at
the symbolizer level by matching the corresponding symbolizer activation property (with the
exception of the raster case):</span>

-   <span style="color: rgb(0,0,0);">mark-composite</span>
-   <span style="color: rgb(0,0,0);">fill-composite</span>
-   <span style="color: rgb(0,0,0);">stroke-composite</span>
-   <span style="color: rgb(0,0,0);">label-composite</span>
-   raster-composite

<div>

<span style="color: rgb(0,0,0);">To apply a composite at the feature type style level instead a
global "composite" property will be used instead.</span>


<span style="color: rgb(0,0,0);">Implementing the new blending Composite objects</span> {#Colorblendingandcompositing-ImplementingthenewblendingCompositeobjects}
---------------------------------------------------------------------------------------

<div>

<span style="color: rgb(0,0,0);">The color blending Composite already have an incomplete open source
implementation as original provided by Roman Guy on his blog, under the BSD license:</span>


<div>

<span
style="color: rgb(0,0,0);"><http://www.curious-creature.com/2006/09/20/new-blendings-modes-for-java2d/comment-page-1/></span>


<div>

<span style="color: rgb(0,0,0);">\
</span>


<div>

<span style="color: rgb(0,0,0);">This code has then been taken over by the SwingX project, embedded
in the swingx-graphics module, improved and released under a dual licence, LGPL and BSD:</span>


<div>

<span
style="color: rgb(0,0,0);"><http://grepcode.com/file/repo1.maven.org/maven2/org.bidib.jbidib.swinglabs.swingx/swingx-graphics/1.6.5-1/org/jdesktop/swingx/graphics/BlendComposite.java#BlendComposite></span>


<div>

The project is unfortunately dead, and the functionality provided is still insufficient, as it only
supports INT RGB(A) images, while GeoTools often paints also against BYTE (A)BGR. 


<div>

The SwingX project is dead, so the most likely outcome is that the class will be merged into
GeoTools. It is not clean if from an IP management point of view we need to rewrite it from scratch
as a consequence, or not


<span style="font-size: 24.0px;line-height: 1.25;">Status</span>

This proposal is under construction.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies)
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#Colorblendingandcompositing-Tasks}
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

API Changes {#Colorblendingandcompositing-APIChanges}
===========

Filter {#Colorblendingandcompositing-Filter}
------

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
package org.geotools.styling;


public interface FeatureTypeStyle extends org.opengis.style.FeatureTypeStyle {
    
    ...    
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
package org.geotools.styling;
public interface FeatureTypeStyle extends org.opengis.style.FeatureTypeStyle {
    
    ...    
 
    /**
     * Determines if a vendor option with the specific key has been set on this FeatureTypeStyle. 
     */
    boolean hasOption(String key);
    /**
     * Map of vendor options for the FeatureTypeStyle.
     * <p>
     * Client code looking for the existence of a single option should use {@link #hasOption(String)}
     * </p>
     */
    Map<String,String> getOptions();
}
```



Documentation Changes {#Colorblendingandcompositing-DocumentationChanges}
---------------------

*I cannot find documentation pages talking about styling? There is just a very basic tutorial*




