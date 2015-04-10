#!/bin/sh

## Clean out the geotools svn dump around revision 30,000.
##
## Step 4: Drop backup files ending with ~
##
## list generated with the java file SvnLister modified with the "~" string

svndumpfilter exclude --drop-empty-revs --renumber-revs \
trunk/geotools2/geotools-src/shapefile/build.xml~  \
trunk/geotools2/geotools-src/gmldatasource/tests/unit/testData/testGML1.gml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test1.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test11.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test12.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test13.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test14.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test2.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test3.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test3a.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test4.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test8.xml~  \
trunk/geotools2/geotools-src/filter/tests/unit/data/test9.xml~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/1881.dbf~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/1881.sbn~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/1881.sbx~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/1881.shp~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/1881.shx~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/statepop.dbf~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/statepop.shp~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/statepop.shx~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/uk.dbf~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/uk.shp~  \
trunk/geotools2/geotools-src/wmsserver/src/webapp/maps/uk.shx~  \
geotools/trunk/gt/module/main/src/org/geotools/filter/function/org.geotools.filter.FunctionExpression~  \
geotools/trunk/gt/pom.xml~  \
geotools/branches/coverages_branch/trunk/gt/pom.xml~  \
< gtsvndump-step03.txt > gtsvndump-step04.txt
