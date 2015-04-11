#!/bin/sh

## Clean out the geotools svn dump around revision 30,000.
##
## Step 7: Drop .class files 
##         --- list generated with SvnLister and endsWith for ".class"
##  N.B. we don't drop the four .class files (found by SvndumpLister) in Martin's 
##       code since we presume he knew what he was doing.

svndumpfilter exclude --drop-empty-revs --renumber-revs \
\
trunk/geotools2/geotools-src/lite-rendering/src/org/geotools/renderer/lite/GeomCollectionIterator.class  \
trunk/geotools2/geotools-src/lite-rendering/src/org/geotools/renderer/lite/GridCoverageRenderer.class  \
trunk/geotools2/geotools-src/lite-rendering/src/org/geotools/renderer/lite/ImageLoader.class  \
trunk/geotools2/geotools-src/lite-rendering/src/org/geotools/renderer/lite/Java2DMark.class  \
trunk/geotools2/geotools-src/lite-rendering/src/org/geotools/renderer/lite/LineIterator.class  \
trunk/geotools2/geotools-src/lite-rendering/src/org/geotools/renderer/lite/LiteRenderer.class  \
trunk/geotools2/geotools-src/lite-rendering/src/org/geotools/renderer/lite/LiteShape.class  \
trunk/geotools2/geotools-src/lite-rendering/src/org/geotools/renderer/lite/PolygonIterator.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/GT30Header.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/GT30Stats.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/GTopo30Writer.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/IEEE32DataSource.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/IEEE32Format.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/IEEE32FormatFactory.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/IEEE32Reader.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/NoDataReplacerOpImage$NoDataReplacerCRIF.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/NoDataReplacerOpImage$NoDataReplacerDescriptor.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/src/org/geotools/gce/ieee32/NoDataReplacerOpImage.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/test/org/geotools/gce/ieee32/GT30ReaderWriterTest.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/test/org/geotools/gce/ieee32/GT30ZipWriterTest.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/test/org/geotools/gce/ieee32/TestCaseSupport$Unzip.class  \
geotools/branches/coverages_branch/trunk/gt/plugin/ieee-32/test/org/geotools/gce/ieee32/TestCaseSupport.class  \
geotools/trunk/gt/plugin/imagemosaic/target/classes/org/geotools/gce/imagemosaic/ImageMosaicFormat.class  \
geotools/trunk/gt/plugin/imagemosaic/target/classes/org/geotools/gce/imagemosaic/ImageMosaicFormatFactory.class  \
geotools/trunk/gt/plugin/imagemosaic/target/classes/org/geotools/gce/imagemosaic/ImageMosaicReader.class  \
geotools/trunk/gt/plugin/imagemosaic/target/test-classes/org/geotools/gce/imagemosaic/ImageMosaicReaderTest.class  \
geotools/trunk/gt/plugin/imagemosaic/target/test-classes/org/geotools/gce/imagemosaic/ImageMosaicServiceTest.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/AsciiGridsImageMetadata.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/AsciiGridsImageMetadataFormat.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/AsciiGridsImageReader.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/AsciiGridsImageReaderSpi.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/AsciiGridsImageWriter$AsciiGridsImageWriteParam.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/AsciiGridsImageWriter.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/AsciiGridsImageWriterSpi.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/LoggerController.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/TestDeletableOperations.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/TestJaiOperations.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/TestManualReader.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/TestManualReaderOperations.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/raster/AsciiGridRaster.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/raster/EsriAsciiGridRaster.class  \
geotools/trunk/spike/imageio/asciigrid/bin/org/geotools/gce/imageio/asciigrid/raster/GrassAsciiGridRaster.class  \
geotools/branches/2.4.x_rs/modules/unsupported/mrsid/target/classes/org/geotools/gce/mrsid/MrSIDFormat.class  \
geotools/branches/2.4.x_rs/modules/unsupported/mrsid/target/classes/org/geotools/gce/mrsid/MrSIDFormatFactory.class  \
geotools/branches/2.4.x_rs/modules/unsupported/mrsid/target/classes/org/geotools/gce/mrsid/MrSIDReader.class  \
geotools/branches/2.4.x_rs/modules/unsupported/mrsid/target/test-classes/org/geotools/gce/mrsid/AbstractMrSIDTestCase.class  \
geotools/branches/2.4.x_rs/modules/unsupported/mrsid/target/test-classes/org/geotools/gce/mrsid/MrSIDVisualizationTest.class  \
geotools/branches/2.4.x_rs/modules/unsupported/mrsid/target/test-classes/org/geotools/gce/mrsid/ServiceTest.class  \
\
< gtsvndump-step05.txt > gtsvndump-step07.txt
