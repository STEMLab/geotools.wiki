

Motivation:

 

Contact:

[Justin Deoliveira](https://github.com/jdeolive)

Tracker:

<https://osgeo-org.atlassian.net/browse/GEOT-XXXX>
Tagline:

Use commons logging across the board


This page represents a counter proposal to [Allow redirection to alternate logging
API](Allow-redirection-to-alternate-logging-API).

Description 
-----------

The use of java logging hampers our ability to work in several environments; most notably
application containers. The defacto standard in this case is for libraries to use the
commons-logging API; which allows\
 for integration with several logging frameworks.

#### Status 





This proposal is under construction.

Voting has not started yet:

-   [Andrea Aime](https://github.com/aaime)
-   [Ian Turton](https://github.com/ianturton)
-   [Justin Deoliveira](https://github.com/jdeolive)
-   [Jody Garnett](https://github.com/jodygarnett)
-   [Martin Desruisseaux](https://github.com/desruisseaux)
-   [Simone Giannecchini](https://github.com/simboss)











## Tasks 

*This section is used to make sure your proposal is complete (did you remember documentation?) and has enough paid or volunteer time lined up to be a success*

            | :white_check_mark: | :no_entry: | :warning:               | :negative_squared_cross_mark: |
------------|--------------------|------------|-------------------------|-------------------------------|
no progress | done               | impeded    | lack mandate/funds/time | volunteer needed              |

1.  depend on commons logging
2.  API changed based on BEFORE / AFTER
3.  Deprecate CommonLogger and Logging methods associated to it!
4.  Update developers guide

API Changes 
-----------

#### BEFORE 

This is a change in dependency only, as such it will effect client projects pom.xml.

```java
import java.util.logging.logger;
...
private static final Logger LOGGER = Logger.getLogger("org.geotools.rendering");
...
LOGGER.fine("bla bla");
LOGGER.finer("bla bla bla");
if(LOGGER.isLoggable(Level.WARNING))
  LOGGER.log(Level.WARNING, "oh my my", exception);
LOGGER.log("bla {0} bla {1}", new Oject[] {p1, p2});
LOGGER.logp(Level.FINE, "org.geotools.myClass", "myMethod", "bla bla);
LOGGER.logrb(Level.FINE, "org.geotools.myClass", "myMethod", "myResourceBundle", "bla bla);
```

#### AFTER 

```java
import org.apache.commons.logging.*;
...
private static final Log LOGGER = LogFactory.getLogger("org.geotools.rendering");

LOGGER.debug("bla bla");
LOGGER.trace("bla bla bla");
if(LOGGER.isWarningEnabled())
  LOGGER.warning("oh my my", exception);
// parametrized logging is un-translatable
// logp in un-translatable to commons logging
// log4b is un-translatable to commons logging
```

Documentation Changes 
---------------------

-   [02 Integration Basics](http://docs.codehaus.org/display/GEOTDOC/02+Integration+Basics)
-   [Logging](http://docs.codehaus.org/display/GEOTDOC/Logging)
-   [5.1.3 Logging](http://docs.codehaus.org/display/GEOT/5.1.3+Logging)




