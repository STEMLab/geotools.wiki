

Tracker:

<http://jira.codehaus.org/browse/GEOT-3569>
Tagline:

Modifying FunctionName to support detailed info about argument/return parameters.







-   [Description](#DetailedArgumentandReturnInfoforFunctionName-Description)
-   [Status](#DetailedArgumentandReturnInfoforFunctionName-Status)
-   [Tasks](#DetailedArgumentandReturnInfoforFunctionName-Tasks)
-   [API Changes](#DetailedArgumentandReturnInfoforFunctionName-APIChanges)
    -   [FunctionName](#DetailedArgumentandReturnInfoforFunctionName-FunctionName)
    -   [FilterFactory2](#DetailedArgumentandReturnInfoforFunctionName-FilterFactory2)
-   [Existing Functions](#DetailedArgumentandReturnInfoforFunctionName-ExistingFunctions)
-   [Variable Arguments](#DetailedArgumentandReturnInfoforFunctionName-VariableArguments)
    -   [Sanity check - Existing Variable Length
        Functions](#DetailedArgumentandReturnInfoforFunctionName-Sanitycheck-ExistingVariableLengthFunctions)




Children:





Description {#DetailedArgumentandReturnInfoforFunctionName-Description}
===========

Currently the FunctionName interface only represents some limited information about a function in
terms of its arguments:

-   number of arguments
-   argument names

This proposal is to extend the list to include:

-   argument types
-   min/max argument occurrences
-   return type

The latest version of the OGC filter specification (FES 2.0) requires that the above information be
included in a filter capabilities document when describing supported functions.

The current patch implementing this proposal can be found
[here](http://jira.codehaus.org/secure/attachment/55041/GEOT-3569.patch).

Status {#DetailedArgumentandReturnInfoforFunctionName-Status}
======

Voting has not started yet:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime): +1
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies) +0
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at) +0
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +0
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive): +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) (current OSGeo representative): +1
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +0

Tasks {#DetailedArgumentandReturnInfoforFunctionName-Tasks}
=====

*This section is used to make sure your proposal is complete (did you remember documentation?) and
has enough paid or volunteer time lined up to be a success*


 

no progress

![(tick)](images/icons/emoticons/check.png)

done

![(error)](images/icons/emoticons/error.png)

impeded

![(warning)](images/icons/emoticons/warning.png)

lack mandate/funds/time

![(question)](images/icons/emoticons/help_16.png)

volunteer needed


1.  ![(tick)](images/icons/emoticons/check.png) API changed based on BEFORE / AFTER
2.  ![(tick)](images/icons/emoticons/check.png) Update default implementation
3.  ![(tick)](images/icons/emoticons/check.png) Update the user guide
4.  ![(tick)](images/icons/emoticons/check.png) Update the existing function implementations

-   [GEOT-3569](https://jira.codehaus.org/browse/GEOT-3569) Add detailed information about Function
    arguments and return type to FunctionName  

API Changes {#DetailedArgumentandReturnInfoforFunctionName-APIChanges}
===========

FunctionName {#DetailedArgumentandReturnInfoforFunctionName-FunctionName}
------------

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interace FunctionName {

  int getArgumentCount();

  List<String> getArgumentNames(); 
}
```



AFTER:

New interface:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
package org.opengis.parameter;

interface Parameter { 
    String getName();

    InternationalString getTitle();
    InternationalString getDescription();
    
    Class<T> getType();
    
    Boolean isRequired();
    int getMinOccurs();
    int getMaxOccurs();
    
    T getDefaultValue();
}
```



Existing Parameter class to extend new interface:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
package org.geotools.data;
class Parameter implements org.opengis.parmameter.Parameter {
  ...
}
```



Modify FunctionName:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
interace FunctionName {

    /** derived from getArgumets() */
    int getArgumentCount();

    /** derived from getArgumets() */
    List<String> getArgumentNames(); 

    List<Parameter<?>> getArguments();

    Parameter<?> getReturn();
}
```



FilterFactory2 {#DetailedArgumentandReturnInfoforFunctionName-FilterFactory2}
--------------

AFTER:

New method:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
    FunctionName functionName(String name, List<Parameter<?>> args, Parameter<?> ret);
```



Existing Functions {#DetailedArgumentandReturnInfoforFunctionName-ExistingFunctions}
==================

In order to take advantage of the new api function implementations will have to be migrated in order
to declare the required information. However since there are numerous function implementations out
there a gradual migration path has to be put in place.

Since all functions today already declare either an argument count, or a set of argument names all
the required information can be derived from that alone. For instance of a function simply declares
that it takes 2 arguments we derive the following:

-   arg1(type=Object.class,min=1,max=1)
-   arg2(type=Object.class,min=1,max=1)
-   return(type=Object.class)

If a function declares two arguments named "foo" and "bar" we derive the following:

-   foo(type=Object.class,min=1,max=1)
-   bar(type=Object.class,min=1,max=1)
-   return(type=Object.class)

Moving forward it is expected that new function implementations will declare arguments explicitly.
And that existing function implementations will do so as the need arises. The following is an
example of how to do so. Consider a function named "strIn" that determines if a "String" is "in" a
list of specified strings. The function arguments are the string being tested for existance, a
boolean determining whether case should be taken into account, and finally a variable list of
candidate string values.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public class StringInFunction extends FunctionImpl {

    static FunctionName NAME = functionName("strIn", "result:Boolean", "string:String", "matchCase:Boolean", "values:String:1,");

    public StringInFunction() {
        setName("strIn");
        functionName = NAME;
    }

    @Override
    public Object evaluate(Object object) {
    ....
}
```



The `functionName` method is static and avaialble to all subclasses of `FunctionImpl` and
`FunctionExpressionImpl`.

Variable Arguments {#DetailedArgumentandReturnInfoforFunctionName-VariableArguments}
==================

Since arguments declare min/max occurrences it is possible to have variable arguments (ie. arguments
that take an arbitrary number of values) and optional arguments.

Obviously this presents challenges when attempting to dispatch a function call using the current
mechanism in which filter functions are invoked. So to maintain backward compatibility and prevent
requiring a different mechanism for invoking filter functions we adopt the same convention as the
Java language in that only the last argument to a function may be variable or optional. This
convention is enforced with the help of a convenience method on the function base class
FunctionImpl.

Sanity check - Existing Variable Length Functions {#DetailedArgumentandReturnInfoforFunctionName-Sanitycheck-ExistingVariableLengthFunctions}
-------------------------------------------------

Note **existing** variable length functions from app-schema and Symbology Encoding (concatenate,
interpolate) has been defined without regards to the above convention.



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public static final FunctionName NAME = functionName("Concatenate", "text:String,2,");
```



Interpolate represents a worst case senario where repeating pairs are required as shown below:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
    /**
     * Make the instance of FunctionName available in
     * a consistent spot.
     */
    public static final FunctionName NAME;
    static {
        Parameter<Object> lookup = new Parameter<Object>("lookup",Object.class,1,1);
        Parameter<Object> table= new Parameter<Object>("data value pairs",Object.class,4,-1);
        Parameter<String> mode = new Parameter<String>(
             "mode", String.class,
             Text.text("mode"),
             Text.text("linear, cosine or cubic"),
             true,1,1,
             MODE_LINEAR,
             new KVP(Parameter.OPTIONS,Arrays.asList(new String[]{MODE_LINEAR, MODE_COSINE, MODE_CUBIC}))
        );
        Parameter<String> method = new Parameter<String>(
                "method",String.class,
                Text.text("method"),
                Text.text("numeric or color"),
                false,0,1,
                METHOD_NUMERIC,
                new KVP(Parameter.OPTIONS,Arrays.asList(new String[]{METHOD_NUMERIC, METHOD_COLOR}))
        );

        NAME = new FunctionNameImpl("Interpolate", lookup, table, mode, method);
    }
```




<span class="aui-icon icon-success">Icon</span>

If you are interested the above interpolate function can be used as in this CQL example (to repalce
a lot of code you often use Rules for):



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
 Interpolate(POP_CNTRY, 0,'#ffffff',1000000,'#cccccc',10000000,'#9999aa',1000000000,'#5555ff',''linear','color')
```



Note the "table" parameter must have a minimum of 4 values to form an interpolation range. The above
example has 4 pairs forming three smooth gradients. Choosing a different MODE would result in a
smoother shift between the gradients.



In addition note the use of Parameter.OPTIONS to indicate arguments that are restricted to a small
set of allowable values.




