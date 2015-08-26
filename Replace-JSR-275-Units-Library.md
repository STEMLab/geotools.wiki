* Contact: [jodygarnett](https://github.com/jodygarnett),[James Hughes](https://github.com/jnh5y)
* Tracker: <https://osgeo-org.atlassian.net/browse/GEOT-1234>
* TLDR: JSR-275 units library is non active
* Branch: <https://github.com/geotools/geotools/tree/matrix>

# Description

The JSR-275 units library responsible for javax.measure packages including SI and NonSI used to handle reference system measurement conversions.

JSR-275 was rejected, leaving several available alternatives.

Reference code example using current JSR-275:
```Java
Measurable<Duration> time = Measure.valueOf(2, MINUTE);
long milliseconds = time.longValue( MILLI(SECOND));
```

References:

* [GEOT-1266](https://osgeo-org.atlassian.net/browse/GEOT-1266) / [GEOT-864](https://osgeo-org.atlassian.net/browse/GEOT-864) - for historical reference we already migrated once from JSR-108 to JSR-275
* For another teams take please see [GEO-190](https://osgeo-org.atlassian.net/browse/GEO-190) - GeoAPI considering sticking with JSR-275 until they hear back from JSR-363
* [geotools-devel email discussion](http://osgeo-org.1560.x6.nabble.com/Replacing-Vecmath-td5185578.html)
* [GeoTools change proposal](http://docs.geotools.org/latest/developer/procedures/proposal.html)

## JSR-363 unitsofmeasure library

Use [JSR-363](https://jcp.org/en/jsr/detail?id=363) replacement proposal started with [unitofmeasurement](https://github.com/unitsofmeasurement) organization on github.

* [uom-re](https://github.com/unitsofmeasurement/unit-ri) - for Java 8 and ME
* [uom-se](https://github.com/unitsofmeasurement/uom-se) - for Java 8 and above  
  
These are available on maven central, BSD license, look good to go.
  
This would require changing imports, and some refactoring as outlined below. 

## UOMO

[uomo](https://github.com/eclipse/uomo/tree/master/bundles/org.eclipse.uomo.units)
  
Require change of imports, but perhaps less refactoring.

## Wait release of JSR-363

We have the option of using JSR-275 (as long as the distribution license works) until such time as JSR-363 is approved (at which point no package changes would be required).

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

````Java
import org.geotools.filter.Filter;
public void exampleMethod( DataStore store, Filter filter){
    FeatureCollection collection = store.getFeatures( filter )
     ...   
}
````

After:

````Java
import org.opengis.filter.Filter;
public void exampleMethod( Source source, Filter filter){
    Collection collection = source.content( filter )
    ...   
}
````