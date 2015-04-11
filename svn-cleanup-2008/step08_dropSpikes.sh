#!/bin/sh

## Clean out the geotools svn dump around revision 30,000.
##
## Step 8: Drop files in spike directories:

svndumpfilter exclude --drop-empty-revs --renumber-revs \
\
geotools/trunk/spike/aaime \
geotools/trunk/spike/cholmes \
geotools/trunk/spike/complex \
geotools/trunk/spike/coveragetools \
geotools/trunk/spike/expr \
geotools/trunk/spike/grib1 \
geotools/trunk/spike/matthias \
geotools/trunk/spike/pnm \
geotools/trunk/spike/server \
geotools/trunk/spike/wizard \
geotools/trunk/spike/zzorn/geotools-renderer3d/example_data/countries.shp \
\
< gtsvndump-step07.txt > gtsvndump-step08.txt

