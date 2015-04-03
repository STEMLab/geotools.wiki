

Motivation:

Add a close method to DataStore API

Contact:

[Andrea Aime](http://docs.codehaus.org/display/~aaime)

Tracker:

<http://jira.codehaus.org/browse/GEOT-1520>
Tagline:


Description {#AddadisposemethodtoDataStoreAPI-Description}
-----------

The DataStore API is missing a dispose() method that would allow the various datastores holding some
kind of resource reference to release it. Notable examples are:

-   ArcSDE and JDBC datastores, that hold onto a connection pool
-   caching datastore wrappers, that hold onto a in memory or disk based cache

#### Status {#AddadisposemethodtoDataStoreAPI-Status}

This proposal is ready for discussion.

Voting:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime) +1
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton) +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive) +1
-   [Jody Garnett](http://docs.codehaus.org/display/~jive) +1
-   [Martin Desruisseaux](http://docs.codehaus.org/display/~desruisseaux) +0
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss) +1

Tasks {#AddadisposemethodtoDataStoreAPI-Tasks}
-----


 

no progress

![(tick)](images/icons/emoticons/check.png)

done

![(error)](images/icons/emoticons/error.png)

impeded

![(warning)](images/icons/emoticons/warning.png)

lack mandate/funds/time

![(question)](images/icons/emoticons/help_16.png)

volunteer needed



 

2.4.0-RC1

 

 

[Andrea Aime](http://docs.codehaus.org/display/~aaime)

API changed based on BEFORE / AFTER

 

[Andrea Aime](http://docs.codehaus.org/display/~aaime)

Provide an emtpy stub in datastore base classes so that most implementations aren't influenced by
the change

 

[Andrea Aime](http://docs.codehaus.org/display/~aaime)

Update JDBC data stores so that they close their connection pool

 

[Saul Farber](http://docs.codehaus.org/display/~saul.farber)

Update ArcSDE data store so that it closes its own connection pool

 

2.5.0-M1

 

 

[Andrea Aime](http://docs.codehaus.org/display/~aaime)

Forward port above changes

 

[Saul Farber](http://docs.codehaus.org/display/~saul.farber)

Forward port ArcSDE changes

 

[Andrea Aime](http://docs.codehaus.org/display/~aaime)

Update demos/example and user guide


API Changes {#AddadisposemethodtoDataStoreAPI-APIChanges}
-----------

#### BEFORE {#AddadisposemethodtoDataStoreAPI-BEFORE}

Before datastore users could only release the connection and hope the datastore would clean up after
itself somehow (usually letting the garbage collector tear down whatever resource was held into
memory):



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
   DataStore myDataStore = ...;
   // use datastore
   ...
   myDataStore = null;
   System.gc(); System.gc(); System.gc(); // clean up pretty please!!!
```



#### AFTER {#AddadisposemethodtoDataStoreAPI-AFTER}

The proposed change is:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface DataStore {
  ...
  /**
   * Releases all resources eventually held by this DataStore. The DataStore and all objects
   * generated out of it are not supposed to be working anymore after this method is called. 
   * This call provides no thread safety guarantees, making sure nothing else goes on while
   * closing the datastore is a responsibility of the client code.
   * Subsequent calls to this method will be treated as no-ops.
   */
  public void dispose();
}
```



Sample use:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
   DataStore myDataStore = null;
   try {
      myDataStore = ...;
      // use data store
      ...
   } finally {
     if(myDataStore != null) 
       myDataStore.dipose();
   }
```



Documentation Changes {#AddadisposemethodtoDataStoreAPI-DocumentationChanges}
---------------------

Please list the pages effected by this proposal.

Website:

-   Update [Upgrade to 2.4](Upgrade-to-2.4) instructions

User Guide:

-   Update examples to reflect changes to the DataStore API

User Manual:

-   Update examples to reflect changes to the DataStore API

Issue Tracker:

-   check related issues to see of problems are affected




