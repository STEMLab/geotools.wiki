#!/bin/sh

## Clean out the geotools svn dump around revision 30,000.
##
## Step 2: Remove massive files
##
## Files were found by using Martin's java classes to get a list of files and their sizes,
## then by running the script to see if svndumpfilter was happy.

svndumpfilter exclude --drop-empty-revs --renumber-revs \
geotools/trunk/gt/plugin/geotiff/test/org/geotools/gce/geotiff/test-data/002025_0100_010722_l7_01_utm21.tif \
geotools/branches/geotiff_simone/test/org/geotools/gce/geotiff/test-data/002025_0100_010722_l7_01_utm21.tif \
geotools/branches/coverages_branch/gt/plugin/geotiff/test/org/geotools/gce/geotiff/test-data/002025_0100_010722_l7_01_utm21.tif \
geotools/branches/fps_exp/gt/plugin/geotiff/test/org/geotools/gce/geotiff/test-data/002025_0100_010722_l7_01_utm21.tif \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-collada.jar \
trunk/geotools2/extbin/filter/lib/xerces.jar \
trunk/geotools2/extbin/gmldatasource/lib/xercesImpl.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-effects.jar \
trunk/geotools2/extbin/gmldatasource/lib/xerces.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme.jar \
trunk/geotools2/extbin/svgsupport/lib/xercesImpl.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/lwjgl-1.0/jar/lwjgl.jar \
trunk/geotools2/extbin/gtbuild/lib/ant-optional-1.4.1.jar \
geotools/trunk/spike/gtapi/libs/JTS-1.6.jar \
geotools/branches/coverages_branch/branches/2.2.x-compatible-GeoServer_1.4.x/spike/expr/libs/JTS-1.6.jar \
trunk/geotools2/extbin/core/lib/JTS.jar \
trunk/geotools2/extbin/svgsupport/lib/batik-awt-util.jar \
trunk/geotools2/extbin/cts-coordtrans/lib/vecmath.jar \
trunk/geotools2/extbin/core/lib/log4j-1.2.3.jar \
trunk/geotools2/extbin/gtbuild/lib/checkstyle-all-2.1.jar \
trunk/geotools2/extbin/gtbuild/lib/nbantext.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/lwjgl-1.0/jar/jinput.jar \
trunk/geotools2/extbin/core/lib/log4j.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/lwjgl-1.0/jar/lwjgl_test.jar \
trunk/geotools2/extbin/svgsupport/lib/batik-svggen.jar \
trunk/geotools2/extbin/gui/lib/mailapi.jar \
trunk/geotools2/extbin/Java2DRendering/lib/commons-collections.jar \
trunk/geotools2/extbin/java2drendering/commons-collections.jar \
trunk/geotools2/extbin/java2drendering/lib/commons-collections.jar \
trunk/geotools2/extbin/svgsupport/lib/batik-dom.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-editors.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-model.jar \
geotools/branches/jgrib-branch/jars/JGriB1-0.9.x.jar \
geotools/branches/2.3.x/ext/coverage_development/coveragetools/lib/commons-cli-2.0-SNAPSHOT.jar \
geotools/trunk/spike/coveragetools/lib/commons-cli-2.0-SNAPSHOT.jar \
trunk/geotools2/extbin/gtbuild/lib/junit.jar \
trunk/geotools2/extbin/mysql/lib/mm.mysql-2.0.14.jar \
trunk/geotools2/extbin/gtbuild/lib/cruisecontrol.jar \
trunk/geotools2/extbin/postgis/lib/postgresql.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-awt.jar \
geotools/branches/coverages_branch/branches/2.2.x-compatible-GeoServer_1.4.x/gt/plugin/arcsde/target/arcsde-2.3.x.jar \
geotools/trunk/spike/coveragetools/lib/commons-io-1.2.jar \
geotools/branches/2.3.x/ext/coverage_development/coveragetools/lib/commons-io-1.2.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/lwjgl-1.0/jar/lwjgl_util.jar \
geotools/branches/2.3.x/ext/coverage_development/ecw/lib/gdal.jar \
geotools/branches/2.3.x/ext/coverage_development/plugins/ecw/lib/gdal.jar \
geotools/trunk/spike/ecw/lib/gdal.jar \
geotools/branches/coverages_branch/branches/2.2.x-compatible-GeoServer_1.4.x/gt/demo/export/target/export-wizzard-2.3.x.jar \
trunk/geotools2/extbin/svgsupport/lib/batik-util.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-sound.jar \
trunk/geotools2/extbin/core/lib/jts-core.jar \
geotools/trunk/gt/modules/unsupported/jhdf/lib/hdflib.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-font.jar \
trunk/geotools2/extbin/wmsserver/lib/servlet-2.2.jar \
trunk/geotools2/extbin/postgis/lib/wkb4j-0.2.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-terrain.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-gamestates.jar \
geotools/trunk/spike/gtapi/libs/units-0.01.jar \
geotools/branches/coverages_branch/branches/2.2.x-compatible-GeoServer_1.4.x/spike/expr/libs/units-0.01.jar \
trunk/geotools2/extbin/core/lib/opengis-css.jar \
trunk/geotools2/extbin/core/lib/commons-logging.jar \
trunk/geotools2/extbin/svgsupport/lib/batik-xml.jar \
geotools/trunk/gt/plugin/imagemosaic/target/gt2-imagemosaic-2.3-SNAPSHOT.jar \
trunk/geotools2/extbin/postgis/lib/postgis.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/lwjgl-1.0/jar/lwjgl_util_applet.jar \
trunk/geotools2/extbin/shapefile/lib/littleEndian.jar \
geotools/trunk/spike/zzorn/geotools-renderer3d/lib/jme-0.11/jme-scene.jar \
geotools/trunk/spike/geowidgets/trunk/stable/jars/GeoWidgets-1.0.M0.jar \
geotools/branches/coverages_branch/branches/2.2.x-compatible-GeoServer_1.4.x/spike/geowidgets/trunk/stable/jars/GeoWidgets-1.0.M0.jar \
geotools/trunk/vecmath \
geotools/branches/coverages_branch/branches/2.2.x-compatible-GeoServer_1.4.x/gt/plugin/gtopo30/test/org/geotools/gce/gtopo30/test-data/W020N90.zip \
geotools/branches/coverages_branch/trunk/gt/plugin/gtopo30/test/org/geotools/gce/gtopo30/testData/W020N90.zip \
geotools/branches/coverages_branch/trunk/trunk/gt/plugin/gtopo30/test/org/geotools/gce/gtopo30/test-data/W020N90.zip \
geotools/trunk/gt/plugin/gtopo30/test/org/geotools/data/gtopo30/testData/W020N90.zip \
geotools/trunk/gt/plugin/gtopo30/test/org/geotools/gce/gtopo30/testData/W020N90.zip \
geotools/trunk/gt/plugin/gtopo30/test/org/geotools/gce/gtopo30/test-data/W020N90.zip \
< gtsvndump-step01.txt > gtsvndump-step02.txt
