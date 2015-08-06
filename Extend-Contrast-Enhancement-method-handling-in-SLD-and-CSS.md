* Contact: [Ian Turton](https://github.com/ianturton) [Daniele Romagnoli](daniele.romagnoli@geo-solutions.it)
* Tracker: [GEOT-5180](https://osgeo-org.atlassian.net/browse/GEOT-5180)
* TLDR: Add support for specific parameterized contrast enhancement methods in SLD & CSS
* Branch: [https://github.com/ianturton/geotools/tree/contrast](https://github.com/ianturton/geotools/tree/contrast)

# Description

The goal is to add some standards remote sensing linear contrast enhancement methods to GeoTools and GeoServer (like this [http://www.r-s-c-c.org/node/240]) with the ability to control the parameters for the stretch which is not possible via the standard SLD:

We need to extend SLD parsing and processing to apply at least linear contrast stretch as per the following elements:

    <ContrastEnhancement>`
      <Normalize>`
       <VendorOption name="algorithm">ClipToMinimumMaximum|StretchToMinimumMaximum|StretchAndClipToMinimumMaximum</VendorOption>`
        <VendorOption name=”minValue”>1</VendorOption>`
        <VendorOption name=”maxValue”>1</VendorOption>`
      </Normalize>`
    </ContrastEnhancement>`

and 
  
    * {
	raster-channels: auto;
	raster-contrast-enhancement: normalize;
	raster-contrast-enhancement-algorithm: ClipToMinimumMaximum;
	raster-contrast-enhancement-parameter: minValue 20 maxValue 30;
	raster-gamma : 0.5;
	raster-color-map: color-map-entry(#008000, 70)
		color-map-entry(#663333, 256);
	raster-gamma: 0.5;
   }

The parsers, translators and XSD-SLD will be updated to allow input and output of existing and new forms of ContrastMethod. 

The new methods will be implemented in `gt-rendering` but will continue to work as before on unparameterized methods. Implementing branch: [https://github.com/dromagnoli/geotools/tree/contrastenhancement](https://github.com/dromagnoli/geotools/tree/contrastenhancement)


## Algorithms

The following Algorithms will be implemented for Normalization (initially):

+ StretchToMinimumMaximum
+ ClipToMinimumMaximum
+ ClipToZeroMaximum 

## Parameters

All parameters will be implemented by using the `<VendorOption name="NAME">VALUE</VendorOption>` style in SLD and a `raster-contrast-enhancement-parameter: NAME VALUE [NAME VALUE]` in CSS. 

For the Normalization algorithms named parameters will be:

+ minValue
+ maxValue

For Logarithmic & Exponential methods the following will be supported:

+ normalizationFactor
+ correctionFactor 

In all cases any `Expression` may be used.

References:

* [geotools-devel email discussion](http://osgeo-org.1560.x6.nabble.com/ContrastEnhancement-SLD-improvements-and-question-on-clipping-td5218264.html)

# Status

Choose one of:

* [ ] Under Discussion
* [x] In Progress
* [ ] Completed
* [ ] Rejected,
* [ ] Deferred

Voting:

* Andrea Aime +1
* Ben Caradoc-Davies: +0
* Christian Mueller
* Ian Turton +1
* Justin Deoliveira
* Jody Garnett +1
* Simone Giannecchini +0

# Tasks

1. Update implementation
2. Verify with test case
3. Remove deprecated code
4. Documentation changes
   * API change make a note [upgrading page](http://docs.geotools.org/latest/userguide/welcome/upgrade.html).
   * Update the user guide with code example

# API Change

The proposal has been implemented in such a way that existing code will compile without change. One item to note is that `ContrastMethod.NORMALIZE` and `ContrastMethod.HISTOGRAM` are no longer enums but are now Strings.

Two new classes are added `Exponential` and `Logarithmic` to allow processing of the new method types, they extend `ContrastMethod` 

The new `ContrastMethod` class goes from:

    @XmlElement("ContrastEnchancement:type")
    public final class ContrastMethod extends CodeList<ContrastMethod> {
    private static final List<ContrastMethod> VALUES = new ArrayList<ContrastMethod>(3);

    @XmlElement("Normalize")
    public static final ContrastMethod NORMALIZE = new ContrastMethod("NORMALIZE");

    @XmlElement("Histogram")
    public static final ContrastMethod HISTOGRAM = new ContrastMethod("HISTOGRAM");

    public static final ContrastMethod NONE = new ContrastMethod("NONE");

    private ContrastMethod(final String name) {
        super(name, VALUES);
    }

    public static ContrastMethod[] values() {
        synchronized (VALUES) {
            return VALUES.toArray(new ContrastMethod[VALUES.size()]);
        }
    }

    public ContrastMethod[] family() {
        return values();
    }

    public static ContrastMethod valueOf(String code) {
        return valueOf(ContrastMethod.class, code);
    }
}

to: 
    
    @XmlElement("ContrastEnhancement:type")
    public interface ContrastMethod {
       public static final String NORMALIZE = "normalize";
       public static final String LOGARITHMIC = "logarithmic";
       public static final String EXPONENTIAL = "exponential";
       public static final String HISTOGRAM = "histogram";
       public Expression getType();
       public Expression getAlgorithm();
       public Map<String, Expression> getParameters();
       public String name();
       public void accept(StyleVisitor visitor);
       public FilterFactory getFilterFactory();
       public void addParameter(String key, Expression value);
       public void setAlgorithm(Expression name);

}
    