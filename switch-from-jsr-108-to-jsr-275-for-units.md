

Motivation:

JSR-108 has been replaced

Contact:

[Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux)

Tracker:

<http://jira.codehaus.org/browse/GEOT-1266>

Tagline:

JSR-275 is ready



-   [Description](#SwitchfromJSR-108toJSR-275forUnits-Description)
    -   [Status](#SwitchfromJSR-108toJSR-275forUnits-Status)
-   [Tasks](#SwitchfromJSR-108toJSR-275forUnits-Tasks)
-   [API Changes](#SwitchfromJSR-108toJSR-275forUnits-APIChanges)
    -   [BEFORE](#SwitchfromJSR-108toJSR-275forUnits-BEFORE)
    -   [AFTER](#SwitchfromJSR-108toJSR-275forUnits-AFTER)
-   [Documentation Changes](#SwitchfromJSR-108toJSR-275forUnits-DocumentationChanges)


Description {#SwitchfromJSR-108toJSR-275forUnits-Description}
===========

We make use of a Units library for keeping track of the difference between meters and feet etc... We
have been making use of an offical JSR-108 jar.

There were two replacements available once we upgraded to Java 5

-   JScience
-   JSR-275

The JSR-275 jar is now officially available:

-   <http://download.java.net/maven/2/net/java/dev/jsr-275/>

Status {#SwitchfromJSR-108toJSR-275forUnits-Status}
------

The work has been completed.

Voting results:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton)
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux) +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#SwitchfromJSR-108toJSR-275forUnits-Tasks}
=====

This section is used to make sure your proposal is complete (did you remember documentation?) and
has enough paid or volunteer time lined up to be a success.


 

no progress

![(tick)](images/icons/emoticons/check.png)

done

![(error)](images/icons/emoticons/error.png)

impeded

![(warning)](images/icons/emoticons/warning.png)

lack mandate/funds/time

![(question)](images/icons/emoticons/help_16.png)

volunteer needed


1.  Fix the dependency in GeoAPI, and deploy a new jar
2.  Fix any and all compile errors (mostly import statements; but may make use of the Quantity
    package with Java 5 generics and catch a few mistakes)
3.  Update the user guide; there is very little documentation on Units use so this will not take
    long.

API Changes {#SwitchfromJSR-108toJSR-275forUnits-APIChanges}
===========

Change the import; use Quantity package.

There is one additional change related to Converter. I will document it in this page when I will
make this change in GeoTools. Since I don't think that many use Converter directly, it will probably
impact few peoples.

BEFORE {#SwitchfromJSR-108toJSR-275forUnits-BEFORE}
------



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
import javax.units.SI;
import javax.units.NonSI;
import javax.units.Unit;
import javax.units.UnitFormat;
import javax.units.Converter;
import javax.units.ConversionException;

Unit PPM = Unit.ONE.multiply(1E-6);
UnitFormat.label(PPM, "ppm");
```



AFTER {#SwitchfromJSR-108toJSR-275forUnits-AFTER}
-----



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
import javax.measure.unit.SI;
import javax.measure.unit.NonSI;
import javax.measure.unit.Unit;
import javax.measure.unit.UnitFormat;
import javax.measure.converter.UnitConverter;
import javax.measure.converter.ConversionException;

Unit PPM = Unit.ONE.times(1E-6);
UnitFormat.getInstance().label(PPM, "ppm");
```



Note the class name change from `Converter` to `UnitConverter`.

Documentation Changes {#SwitchfromJSR-108toJSR-275forUnits-DocumentationChanges}
=====================

We will need to change the following:

-   Developers Guide references to JSR-108
-   User Guide references to JSR-108




