* Contact: [jodygarnett](https://github.com/jodygarnett
* Interested Parties: George Percivall (OGC), Stephane Fellah (Image Matters LLC)
* Tracker: N/A
* TLDR: Upgrade to GeoAPI 3.0.0 interfaces
* Branch: N/A

# Description

_We expect proposals to be used to bounce ideas off the community before you have secured budget for the work. This is your chance to ask for a sanity check, confirm the technical approach and see if you forgot anything (such as documentation or QA requirements). Please present this proposal requirement to your management or customer as a way to reduce risk._

GeoTools makes use of the *org.opengis* packages to define common data structures for interoperability. These interfaces were defined in collaboration with the GeoAPI project - sadly we are not using the latest stable GeoAPI 3.0.0 release.

I am providing this proposal to determine the amount of work required to upgrade to GeoAPI 3.0.0 interfaces, and determine if any parties are interested in doing the work.

Packages overlapping with geoapi 3.0.0: the subject of this proposal.

* org.opengis.metdata.* - details to be determined
* org.opengis.referencing.* - details to be determined

Packages overlapping with geoapi "pending": for future consideration.

* org.opengis.feature.* - details to be determined

*Consideration:* It may be worth targeting GeoAPI 3.1 currently available as a SNAPSHOT.

* As long as the standard is not fixed there may be room to resolve any differences that have occurred.
* This would require an OGC member to participate with the GeoAPI project an iron out any differences.

*Alternative:* effected applications can use seperate classloaders to load both *geoapi-3.0.0* and *gt-opengis* concurrently.

* This approach represents fairly advanced use of Java.
* Stephane Fellah (Image Matters LLC) indicates this inconvenient for downstream developers

*Alternative:* migrating interfaces to org.geotools and avoiding the use of org.opengis packages?
  
* While this would only take weeks to do in GeoTools it would necisitate hundreds of hours in downstream applications.
* Method level incompatibilities would prevent an an object implementing both interfaces concurrently - requiring the use of wrappers for interoperability
* Significantly this would preclude further involvement in the GeoAPI project for both GeoTools and downstream projects

References:

* OGC documents
* design docs
* [geotools-devel email discussion](http://osgeo-org.1560.x6.nabble.com/Replacing-Vecmath-td5185578.html)
* [GeoTools change proposal](http://docs.geotools.org/latest/developer/procedures/proposal.html)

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

1. Add dependency on geoapi 3.0.0
2. Remove duplicated interfaces from opengis module
3. Migrate implementations to changed interfaces
   
   * we need a list here to determine scope

4. Migrate documentation and code examples to changed interfaces.
5. Provide update instructions for geotools user manual

   * [upgrading page](http://docs.geotools.org/latest/userguide/welcome/upgrade.html).

6. Coordinate migration with effected downstream projects:
   
   * GeoServer:
   * GeoGig:
   * GeoMesa:
   * GeoScript
   * uDig

# API Change

This section will need to be fill in after a comparison between gt-opengis interfaces and geoapi 3.0.0:

Before:

````Java
// unknown pending review of geoapi 3.0.0 differences
````

After:

````Java
// unknown pending review of geoapi 3.0.0 differences
````