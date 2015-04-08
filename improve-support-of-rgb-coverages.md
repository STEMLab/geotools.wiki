

Motivation:

Need better cohabitation between geophysics and photographic views

Contact:

[Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux)

Tracker:

TBD


Description 
-----------

Status 
------

This proposal is currently under construction (it was listed against 2.5.x but has no history).

Tasks 
=====

API Change 
==========

BEFORE 
------



```java
class GridCoverage2D {
   GridCoverage2D geophysics(boolean);
}
```



AFTER 
-----



```java
enum ViewType {
    NATIVE, PACKED, RENDERED, GEOPHYSICS, PHOTOGRAPHIC, SAME
}

class GridCoverage2D {
   GridCoverage2D view(ViewType);
}
```






