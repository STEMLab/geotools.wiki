

Contact:

[Jody Garnett](https://github.com/jodygarnett)

Tracker:

<https://jira.codehaus.org/browse/GEOT-3519>

Tagline:

describe a function







-   [Description](#DescribeFunctionwithFunctionName-Description)
-   [Status](#DescribeFunctionwithFunctionName-Status)
    -   [Tasks](#DescribeFunctionwithFunctionName-Tasks)
    -   [Function API Change](#DescribeFunctionwithFunctionName-FunctionAPIChange)
    -   [Documentation Changes](#DescribeFunctionwithFunctionName-DocumentationChanges)




Children:





Description {#DescribeFunctionwithFunctionName-Description}
===========

The gt-opengis interfaces provide the concept of \***FunctionName**\*. We currently make
FunctionName available through the FunctionFactory interface; this offers a the name of the
function, the number of arguments, and the names of each argument that can be presented to the user.

Our default implementation, DefaultFunctionFinder, using FactorySPI reflection against Function
implementation is is only able to fake this information.

I would like to make this information available by adding:

-   Function.getFunctionName()
-   FunctionFinder.getFunctionNames()
-   FilterFactory.functionName(name, nargs, argNames)

See tasks for a description of the current patch.

The optional part of this proposal has been carved off as a separate undertaking: [FilterFactory
cleanup](FilterFactory-cleanup)

Status {#DescribeFunctionwithFunctionName-Status}
======

This proposal needs some discussion; but it already has a patch on the attached JIRA.

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +0
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +0
-   [Christian Mueller](https://github.com/mcrmcr) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](https://github.com/jodygarnett) +1
-   [Michael Bedward](http://docs.codehaus.org/display/~mbedward) +1
-   [Simone Giannecchini](https://github.com/simboss) +0

Tasks {#DescribeFunctionwithFunctionName-Tasks}
-----


 

no progress

:white_check_mark:

done

:no_entry:

impeded

:warning:

lack mandate/funds/time

:negative_squared_cross_mark:

volunteer needed


1.  :white_check_mark: Add Filter.getFunctionName()
2.  :white_check_mark: Update the base classes (so existing implementations
    will work)
3.  :white_check_mark: Update the unique implementations (making use of
    static NAME field where provided)
4.  :white_check_mark: Remove deprecated
    CommonFactoryFinder.getFunctionExpression() as it has not been used or useful for ages
5.  :white_check_mark: Update DefaultFunctionFactory to use Name
    information (yay!)
6.  :white_check_mark: Addition of FilterFactory.functionName(String name,
    int nargs, List\<String\> argNames) (preexisting mistake)
7.  :white_check_mark: No sample code is effected by this change
8.  Update the user guide diagram and text for Function

Function API Change {#DescribeFunctionwithFunctionName-FunctionAPIChange}
-------------------

BEFORE



```java
public interface Function extends Expression {
    String getName();
    List<Expression> getParameters();
    Literal getFallbackValue();
}
interface FilterFactory {
    ....
    /** function name */
    FunctionName functionName(String name, int nargs);
    ...
}
class FunctionFinder {
   ..
}
```



AFTER



```java
public interface Function extends Expression {
    String getName();
    FunctionName getFunctionName();
    List<Expression> getParameters();
    Literal getFallbackValue();
}
interface FilterFactory {
    ....
    /** function name */
    FunctionName functionName(String name, int nargs);
    FunctionName functionName(String name, int nargs, List<String> argNames);
    ...
}
class FunctionFinder {
   List<FunctionName> getAllFunctionDescriptions()
   FunctionName findFunctionDescription(String)
   ..
}
```



Documentation Changes {#DescribeFunctionwithFunctionName-DocumentationChanges}
---------------------

-   <http://docs.geotools.org/latest/userguide/library/opengis/filter.html>
-   <http://docs.geotools.org/latest/userguide/library/main/filter.html>
-   [Upgrade to 8.0](Upgrade-to-8.0)




