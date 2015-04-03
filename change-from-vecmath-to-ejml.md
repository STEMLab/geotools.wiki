Details:

* Contact: tyler
* Tracker: GEOT-22
* Tagline: matrix magic
* Branch: <https://github.com/geotools/geotools/tree/matrix>

Description
===========

We have a long standing technical debt to Replace Vecmath (see link for technical and license
reasons). <span style="line-height: 1.4285715;">The EJML has been suggested as a good alternative
for the project. </span><span style="line-height: 1.4285715;">This task is a blocker
for </span>[Publish to Maven Central
Repository](Publish-to-Maven-Central-Repository)<span
style="line-height: 1.4285715;"> and will need to be resolved for GeoGig and uDig incubation with
LocationTech.</span>

We have two uses of vecmath:

-   As a data structure GeneralMatrix (which extends GMatrix) with the operations that are used
    are<span style="line-height: 1.4285715;"> multiply, invert, negate, and transform.</span>
-   <span style="line-height: 1.4285715;">Delegating to Matrix3d multiply and
    Matrix4d.muiltiply</span>

References:

-   [Replace Vecmath](Replace-Vecmath)
-   [efficient-java-matrix-library](http://efficient-java-matrix-library)
-   [geotools-devel email
    discussion](http://osgeo-org.1560.x6.nabble.com/Replacing-Vecmath-td5185578.html)
-   [SimpleMatrix](http://ejml.org/javadoc/org/ejml/simple/SimpleMatrix.html) (javadoc)
-   [SimpleMatrix.java](https://code.google.com/p/efficient-java-matrix-library/source/browse/trunk/src/org/ejml/simple/SimpleMatrix.java)
    (src)

<span style="font-size: 24.0px;line-height: 1.25;">Status</span>

This proposal is under construction.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +1
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks
=====


1.  Bench mark reprojection performance
2.  Add dependency on EJML and use SimpleMatrix for the two cases where we need to delegate a 3D and
    4D Matrix
3.  Change GeneralMatrix to delegate to DenseMatrix64F (using SimpleMatrix / BaseMatrix as a guide
    on how to do this).
    1.  It is tempting to extend BaseMatrix, but it always creates a new matrix

4.  Implement the XMatrix and Matrix (for method compatibility) using the DenseMatrix64F delegate
5.  Benchmark again to ensure we do not have a performance regression
6.  No documentation changes are expected, but we should warn users in the update instructions

API Changes
===========

GeneralMatrix
-------------

BEFORE:

    public class GeneralMatrix extends GMatrix implements XMatrix {
        public GeneralMatrix(final int size) {
            super(size, size);
        }
        public GeneralMatrix(final int numRow, final int numCol) {
            super(numRow, numCol);
        }
        // public void invert() provided by superclass
    }

AFTER:

    public class GeneralMatrix implements XMatrix {
        DenseMatrix64F mat;
        public GeneralMatrix(final int size) {
            super(size, size);
        }
        public GeneralMatrix(final int numRow, final int numCol) {
            mat = new DenseMatrix64F( numRows, numCol);
        }
        // invert matrix in place (no copy)
        public void invert() {
            if( !CommonOps.invert(mat,mat) ) {
                throw new SingularMatrixException();
            }
       }
       ...
    }

Documentation Changes
---------------------

No documentation changes are expected.




