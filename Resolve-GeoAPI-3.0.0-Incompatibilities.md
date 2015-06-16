* Contact: [jodygarnett](https://github.com/jodygarnett)
* Interested Parties: George Percivall (OGC), Stephane Fellah (Image Matters LLC), Kirk Jensen (Image Matters LLC)
* Tracker: N/A
* TLDR: Upgrade to GeoAPI 3.0.0 interfaces
* Branch: N/A

# Description

_We expect proposals to be used to bounce ideas off the community before you have secured budget for the work. This is your chance to ask for a sanity check, confirm the technical approach and see if you forgot anything (such as documentation or QA requirements). Please present this proposal requirement to your management or customer as a way to reduce risk._

GeoTools makes use of the *org.opengis* packages to define common data structures for interoperability. These interfaces were defined in collaboration with the GeoAPI project - sadly we are not using the latest stable GeoAPI 3.0.0 release.

I am providing this proposal to determine the amount of work required to upgrade to GeoAPI 3.0.0 interfaces, and determine if any parties are interested in doing the work.

Discussion:

* [geotools-gt2-users](http://osgeo-org.1560.x6.nabble.com/Unethical-use-of-GeoAPI-library-in-Geotools-td5188705.html)

References:

* source code:
  
  https://github.com/opengeospatial/geoapi/tree/3.0.0
  
  https://github.com/geotools/geotools/tree/master/modules/library/opengis
  
* javadocs:
  
  http://docs.geotools.org/latest/javadocs/
  
  http://www.geoapi.org/snapshot/javadoc/index.html

* background:
  
  [GeoAPI 2.3](http://www.geoapi.org/2.3/index.html)
  
  [End of GeoAPI involvement](http://geotoolsnews.blogspot.ca/2011/01/end-of-geoapi-involvement.html)

  [Refactor OpenGIS](Refactor-OpenGIS)
  
  [DataAccess super class for DataStore](DataAccess-super-class-for-DataStore)
  
  [SQLEncoder Upgrade to GeoAPI Filters](SQLEncoder-Upgrade-to-GeoAPI-Filters)
  
  [Update Style Interfaces to use GeoAPI Filter](Update-Style-Interfaces-to-use-GeoAPI-Filter)

## Expected Changes

This section can be filled in with details based on a code audit, described in the tasks section below.

:no_entry: conflict, :warning: upgrade, :white_check_mark: no change.

**Feature and coverage**:

* :no_entry: org.opengis.feature	Defines the structure and content of views of real-world phenomenon.
* :no_entry: org.opengis.feature.type	 

I am under the impression the proposed interfaces used by GeoTools were not maintained for GeoAPI 3.0.0.

**Geometry and Topology**:

* :warning: org.opengis.geometry	 
* :warning: org.opengis.geometry.coordinate	 
* :warning: org.opengis.geometry.primitive	 

Expect only minor changes; these interfaces are not heavily used in GeoTools. We may need to propose some "expandToInclude" methods for GeoAPI 3.1.0.
 
**Spatial Referencing by Coordinates**:

* :warning: org.opengis.parameter	Description and storage of parameter values.
* :warning: org.opengis.referencing	Base interfaces for reference systems.
* :warning: org.opengis.referencing.crs	Coordinate reference systems (coordinate systems with a datum).
* :warning: org.opengis.referencing.cs	Coordinate systems and their axis.
* :warning: org.opengis.referencing.datum	Geodetic datum (the relationship of a coordinate system to the earth).
* :warning: org.opengis.referencing.operation	Coordinate operations (relationship between any two coordinate reference systems).
* :warning: org.opengis.temporal	 

Expect minor but annoying changes, a careful method by method audit is needed here.
 
**Metadata:**

* :warning: org.opengis.metadata	The metadata root entity.
* :warning: org.opengis.metadata.acquisition	Acquisition information.
* :warning: org.opengis.metadata.citation	Type for citing a resource and information about the responsible party.
* :warning: org.opengis.metadata.constraint	Restrictions placed on data (legal and security constraints).
* :warning: org.opengis.metadata.content	Identification of the feature catalogue used, or description of the content of a coverage dataset.
* :warning: org.opengis.metadata.distribution	Information concerning the distributor of, and options for obtaining, a resource.
* :warning: org.opengis.metadata.extent	Geographic, vertical and temporal extents.
* :warning: org.opengis.metadata.identification	Information to uniquely identify the data or service.
* :warning: org.opengis.metadata.lineage	Sources and production processes used in producing a dataset.
* :warning: org.opengis.metadata.maintenance	Scope and frequency of updating data.
* :warning: org.opengis.metadata.quality	Data quality and positional accuracy.
* :warning: org.opengis.metadata.spatial	Information concerning the mechanisms used to represent spatial information in a dataset.

Expect minor but annoying changes, a careful method by method audit is needed here.

**Base package**

* :warning: org.opengis.annotation	Set of annotations mapping GeoAPI interfaces to Open Geospatial UML or XML schemas.
* :warning: org.opengis.util	A set of base types from ISO 19103 which can not be mapped directly from Java, plus utilities.

Not familiar with the details, careful audit needed here.

## Alternative: GeoAPI 3.1

It may be worth targeting GeoAPI 3.1 currently available as a SNAPSHOT:

* As long as the standard is not fixed there may be room to resolve any differences that have occurred.
* This would require an OGC member to participate with the GeoAPI project an iron out any differences.

## Alternative: Classloaders

Effected applications can use seperate classloaders to load both *geoapi-3.0.0* and *gt-opengis* concurrently.

* This approach represents fairly advanced use of Java.
* Stephane Fellah (Image Matters LLC) indicates this inconvenient for downstream developers

## Alternative: Migrate Interfaces to org.geotools

What would it take to migrating interfaces to org.geotools and avoiding the use of org.opengis packages?
  
* While this would only take weeks to do in GeoTools it would necisitate hundreds of hours in downstream applications.
* Method level incompatibilities would prevent an an object implementing both interfaces concurrently - requiring the use of wrappers for interoperability
* Significantly this would preclude further involvement in the GeoAPI project for both GeoTools and downstream projects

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

1. Code Audit of changes between gt-opengis and geoapi 3.0.0:
   
   We need to determine what has changed prior to planning the upgrade. It may be easier to do this on a branch by changing the dependency and seeing what has broken.

2. Change dependency:
   
   * Add dependency on geoapi 3.0.0
   * Remove duplicated interfaces from opengis module
   * Extend interfaces as required for compatibility or clarification
     (see code example below for an example)

3. Migrate implementations to changed interfaces.
   
   * This task will need to be filled in based on the result of the code audit above.

5. Migrate GeoTools documentation and code examples to changed interfaces
6. Provide update instructions for geotools user manual

   * [upgrading page](http://docs.geotools.org/latest/userguide/welcome/upgrade.html).

7. Coordinate migration with effected downstream projects:
   
   * GeoServer:
   * GeoGig:
   * GeoMesa:
   * GeoScript
   * uDig

8. Issue a milestone release for early feedback.

# API Change

This section will need to be fill in after a comparison between gt-opengis interfaces and geoapi 3.0.0.

Before contents of gt-opengis include:

````Java
// example of conflict needed
````

After:

````Java
// example of conflict needed
````