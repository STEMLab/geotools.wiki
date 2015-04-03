
The vecmath jar was originally shipped as part of the java extensions for Java 3D. It is a pretty
good library - that we use for matrix calculations in the gt-referencing module.

We are using the older version here on the 1.3.2 tag:

-   [LICENSE.txt](https://java.net/projects/vecmath/sources/svn/content/tags/rel-1_3_2-fcs/LICENSE.txt?rev=144)
-   [LICENSE-JDL.txt](https://java.net/projects/vecmath/sources/svn/content/tags/rel-1_3_2-fcs/LICENSE-JDL.txt?rev=144)
-   [LICENSE-JRL.txt](https://java.net/projects/vecmath/sources/svn/content/tags/rel-1_3_2-fcs/LICENSE-JRL.txt?rev=144)

Unfortunately not technically open source. As shown by the above three links it has a Java Research
License (JRL) for academics wanting to experiment or Java Distribution License (JDL) for commercial
binary distribution.

With upgrading no longer an option there is a wide range of options:

-   <http://jscience.org/>
-   <https://code.google.com/p/efficient-java-matrix-library/>
-   <https://code.google.com/p/gwt-vecmath/> \<-- perhaps a drop in replacement
-   [JAMA](http://math.nist.gov/javanumerics/jama/)
-   [COLT](http://acs.lbl.gov/~hoschek/colt/)
-   <http://mikiobraun.github.io/jblas/> \<-- seems to be fast
-   [Apache commons math](http://commons.apache.org/math/)
-   <span style="color: rgb(0,0,0);">[Efficient Java Matrix
    Library](https://code.google.com/p/efficient-java-matrix-library/) (EJML) \<-- recommended on
    email list</span>

There is some stack exchange discussion on [performance of java matrix
libraries ](http://stackoverflow.com/questions/529457/performance-of-java-matrix-math-libraries)which
was inconclusive.



**Official Fork is GPL**



There is an official fork here <https://java.net/projects/vecmath>. <span
style="line-height: 1.4285715;">Unfortunately it is has migrated (like the JRE) to using a GPL
license making it unsuitable for use in GeoTools.</span>

<span style="line-height: 1.4285715;"> </span><span style="line-height: 1.4285715;">See the use of
LICENSE.txt on svn trunk:</span>

-   [LICENSE.txt](https://java.net/projects/vecmath/sources/svn/content/trunk/LICENSE.txt?rev=144)

We could drop back to an older version 1.3.1 tag which is on maven central (but still seems to be
under binary distribution license).






