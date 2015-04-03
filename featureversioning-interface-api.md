

Contact:

[Walter Deane](http://docs.codehaus.org/display/~walterdeane)

Tracker:

<http://jira.codehaus.org/browse/GEOT-3770>

Tagline:







-   [Description](#FeatureVersioninginterfaceapi-Description)
-   [Status](#FeatureVersioninginterfaceapi-Status)
-   [Tasks](#FeatureVersioninginterfaceapi-Tasks)
-   [API Changes](#FeatureVersioninginterfaceapi-APIChanges)
    -   [FeatureSourceVersioning](#FeatureVersioninginterfaceapi-FeatureSourceVersioning)
    -   [FeatureVersioning](#FeatureVersioninginterfaceapi-FeatureVersioning)
    -   [FeatureDiffReader](#FeatureVersioninginterfaceapi-FeatureDiffReader)
    -   [FeatureDiff](#FeatureVersioninginterfaceapi-FeatureDiff)
    -   [Documentation Changes](#FeatureVersioninginterfaceapi-DocumentationChanges)




Children:





Description {#FeatureVersioninginterfaceapi-Description}
===========

This is a request for an addition to the GeoTools api to provide a framework for FeatureVersioning.
This is based largely on a simplified form of the defunct versioned PostGIS project. I have altered
interfaces to use feature instead of simplefeature so that it would be more useful for complex
features in the future.

Status {#FeatureVersioninginterfaceapi-Status}
======

This proposal is withdrawn.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies)
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#FeatureVersioninginterfaceapi-Tasks}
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

API Changes {#FeatureVersioninginterfaceapi-APIChanges}
===========

FeatureSourceVersioning {#FeatureVersioninginterfaceapi-FeatureSourceVersioning}
-----------------------

NEW



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
package org.geotools.data;
import java.io.IOException;
import org.geotools.feature.FeatureCollection;
import org.geotools.feature.FeatureSource;
import org.opengis.filter.Filter;
public interface FeatureSourceVersioning <T extends FeatureType, F extends Feature> extends FeatureSource<T, F>{
    public FeatureCollection getLog(String fromVersion, String toVersion, Filter filter, String[] userIds, int maxRows) throws IOException;
    public FeatureDiffReader getDifferences(String fromVersion, String toVersion, Filter filter, String[] userIds) throws IOException;
    public String getVersion() throws IOException, UnsupportedOperationException;
}
```



FeatureVersioning {#FeatureVersioninginterfaceapi-FeatureVersioning}
-----------------

NEW



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
package org.geotools.data;
import java.io.IOException;
import org.opengis.filter.Filter;
public interface FeatureVersioning <T extends FeatureType, F extends Feature>  extends FeatureLocking<T, F>, FeatureSourceVersioning<T, F>{
    public void rollback(String toVersion, Filter filter, String[] users) throws IOException;
}
```



FeatureDiffReader {#FeatureVersioninginterfaceapi-FeatureDiffReader}
-----------------

NEW



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
package org.geotools.data;
import java.io.IOException;
import java.util.NoSuchElementException;
import org.opengis.feature.FeatureType;
public interface FeatureDiffReader {
    public String getFromVersion();
    public String getToVersion();
    public FeatureType getSchema();
    public FeatureDiff next() throws IOException, NoSuchElementException;
    public boolean hasNext() throws IOException;
    public void close() throws IOException;
}
```



FeatureDiff {#FeatureVersioninginterfaceapi-FeatureDiff}
-----------

NEW



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
package org.geotools.data;
import java.util.List;
import org.opengis.feature.Feature;
public interface FeatureDiff {
    public String getID();
    public String getMessage();
    public Feature getFeature();
    public Feature getOldFeature();
}
```



Documentation Changes {#FeatureVersioninginterfaceapi-DocumentationChanges}
---------------------

*list the pages effected by this proposal*

-   <http://docs.geotools.org/latest/userguide/library/opengis/filter.html> [06
    FeatureSource](http://docs.codehaus.org/display/GEOTDOC/06+FeatureSource) update to reflect api
    change
-   <http://docs.geotools.org/latest/userguide/library/opengis/filter.html>[10
    Data](http://docs.codehaus.org/display/GEOTDOC/10+Data) updated to reflect api change




