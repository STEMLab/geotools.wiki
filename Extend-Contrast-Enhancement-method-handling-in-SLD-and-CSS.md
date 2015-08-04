* Contact: [Ian Turton](https://github.com/ianturton)
* Tracker: [GEOT-5180](https://osgeo-org.atlassian.net/browse/GEOT-5180)
* TLDR: Add support for specific parameterized contrast enhancement methods in SLD & CSS
* Branch: [https://github.com/ianturton/geotools/tree/contrast](https://github.com/ianturton/geotools/tree/contrast)

# Description

The goal is to add some standards remote sensing linear contrast enhancement methods to GeoTools and GeoServer (like this [http://www.r-s-c-c.org/node/240]) with the ability to control the parameters for the stretch which is not possible via the standard SLD:

We need to extend SLD parsing and processing to apply at least linear contrast stretch as per the following elements:

    <ContrastEnhancement>`
      <Normalize>`
       <Algorithm>ClipToMinimumMaximum|StretchToMinimumMaximum|StretchAndClipToMinimumMaximum</Algorithm>`
        <Parameter name=”minValue”>1</Parameter>`
        <Parameter name=”maxValue”>1</Parameter>`
      </Normalize>`
    </ContrastEnhancement>`

and 
  
    * {
	raster-channels: auto;
	raster-contrast-enhancement: normalize;
	raster-contrast-enhancement-algorithm: ClipToMinimumMaximum;
	raster-contrast-enhancement-parameter: min 20 max 30;
	raster-gamma : 0.5;
	raster-color-map: color-map-entry(#008000, 70)
		color-map-entry(#663333, 256);
	raster-gamma: 0.5;
   }


References:

* [geotools-devel email discussion](http://osgeo-org.1560.x6.nabble.com/ContrastEnhancement-SLD-improvements-and-question-on-clipping-td5218264.html)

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
* Jody Garnett
* Simone Giannecchini

# Tasks

_This section is used to make sure your proposal is complete (did you remember documentation?) and has enough paid or volunteer time lined up to be a success. Use initials to indicate volunteer, or :warning: where volunteer is neededs. Proposals that lack resources to be successful are unlikely to be approved._

1. Update implementation
2. Verify with test case
3. Remove deprecated code
4. Documentation changes
   * API change make a note [upgrading page](http://docs.geotools.org/latest/userguide/welcome/upgrade.html).
   * Update the user guide with code example

# API Change

Before:

    import org.geotools.filter.Filter;
    public void exampleMethod( DataStore store, Filter filter){
        FeatureCollection collection = store.getFeatures( filter )
         ...   
    }

After:

    import org.opengis.filter.Filter;
    public void exampleMethod( Source source, Filter filter){
        Collection collection = source.content( filter )
        ...   
    }