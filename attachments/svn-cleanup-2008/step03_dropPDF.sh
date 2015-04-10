#!/bin/sh

## Clean out the geotools svn dump around revision 30,000.
##
## Step 3: Drop PDF files from Adrian's Manual's and other specs

svndumpfilter exclude --drop-empty-revs --renumber-revs \
\
geotools/trunk/gt/doc/C/output \
geotools/trunk/gt/doc/user_manual/C/output \
\
udig/branches/1.0.x/gt/filter/spec/02-059.pdf \
geotools/trunk/spike/geowidgets/trunk/stable/doc/GeoWidgets_Guide_20051011.pdf \
\
< gtsvndump-step02.txt > gtsvndump-step03.txt
