

Contact:

[Daniele Romagnoli](http://docs.codehaus.org/display/~dany111)

Tracker:

<http://jira.codehaus.org/browse/GEOT-4640>
Tagline:

 







-   [Description](#AdddeletesupportonStructuredGridCoverage2DReader-Description)
    -   [Implementation
        changes](#AdddeletesupportonStructuredGridCoverage2DReader-Implementationchanges)
-   [Status](#AdddeletesupportonStructuredGridCoverage2DReader-Status)
-   [Tasks](#AdddeletesupportonStructuredGridCoverage2DReader-Tasks)
-   [API Changes](#AdddeletesupportonStructuredGridCoverage2DReader-APIChanges)
    -   [StructuredGridCoverage2DReader](#AdddeletesupportonStructuredGridCoverage2DReader-StructuredGridCoverage2DReader)
    -   [FileSetManager](#AdddeletesupportonStructuredGridCoverage2DReader-FileSetManager)
    -   [Usage Examples](#AdddeletesupportonStructuredGridCoverage2DReader-UsageExamples)
    -   [Documentation
        Changes](#AdddeletesupportonStructuredGridCoverage2DReader-DocumentationChanges)




Children:





Description {#AdddeletesupportonStructuredGridCoverage2DReader-Description}
===========

<div>

<div>

<div>

This proposal aims on adding the capability to do a cleanup/<span class="il">delete</span> of a
coverageStore/GridCoverageReader.


<div>

Some readers/stores like the imageMosaic one, deal with a set of ancillary files and create a set of
new files as well when configured.


<div>

Right now there is no way to fully purge a store/reader. The user have to manually delete all the
granules, the auxiliary files as well as to remove the records from the database/feature store if
any (as in the imageMosaic case).


<div>

A delete method will allow to do all these cleanup through a simple method invokation. The <span
class="il">Reader</span>, which is the only one which has full knowledge of the data structure, will
do that cleanup operation by also potentially delegating some jobs to the underlying <span
class="il">readers</span>




<div>

As an instance, an ImageMosaic made of NetCDFs, will delegate some cleanup to the underlying NetCDF
<span class="il">readers</span> (which implements the StructuredGridCoverage2DReader too) to <span
class="il">delete</span> hidden files and purge quick access DBs.


Implementation changes {#AdddeletesupportonStructuredGridCoverage2DReader-Implementationchanges}
----------------------

The updated **StructuredGridCoverage2Dreader** will define a new **delete** method to cleanup
everything associated to the reader. Moreover, the **removeCoverage** method will be updated by
adding a *delete* parameter to specify whether the coverage Removal should also take care of
deleting the referred files. Finally, a new ***FileSetManager*** interface will be defined in order
to take note of sidecar/auxiliary files, remove or purge them. Specific FileSystem related
implementation will also phisically remove or purge files from disk.

Status {#AdddeletesupportonStructuredGridCoverage2DReader-Status}
======

Voting has started:

-   [Andrea Aime](http://docs.codehaus.org/display/~aaime)
-   [Ben Caradoc-Davies](http://docs.codehaus.org/display/~bencaradocdavies)
-   [Christian Mueller](http://docs.codehaus.org/display/~christian.mueller@nvoe.at)
-   [Ian Turton](http://docs.codehaus.org/display/~ianturton): +1
-   [Justin Deoliveira](http://docs.codehaus.org/display/~jdeolive)
-   [Jody Garnett](http://docs.codehaus.org/display/~jive)
-   [Simone Giannecchini](http://docs.codehaus.org/display/~simboss)

Tasks {#AdddeletesupportonStructuredGridCoverage2DReader-Tasks}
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


1.  API changed based on BEFORE / AFTER ![(tick)](images/icons/emoticons/check.png)
2.  Remove deprecated code from GeoTools project ![(tick)](images/icons/emoticons/check.png)
3.  Implement it on imageMosaic and test it against H2 ![(tick)](images/icons/emoticons/check.png)
4.  Update the user guide

API Changes {#AdddeletesupportonStructuredGridCoverage2DReader-APIChanges}
===========

StructuredGridCoverage2DReader {#AdddeletesupportonStructuredGridCoverage2DReader-StructuredGridCoverage2DReader}
------------------------------

BEFORE:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface StructuredGridCoverage2DReader extends GridCoverage2DReader {
    ...
    boolean removeCoverage(String coverageName) throws IOException, UnsupportedOperationException;
    ...    
}
```



AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface StructuredGridCoverage2DReader extends GridCoverage2DReader {
    ...
    /**
     * @deprecated use {@link #removeCoverage(String, boolean)}
     */
    boolean removeCoverage(String coverageName) throws IOException, UnsupportedOperationException;
    
    /**
     * removes a granule store for the specified coverageName. Also tries to delete the related files if requested
     */ 
    boolean removeCoverage(String coverageName, boolean delete) throws IOException, UnsupportedOperationException;
    
    /**
     * delete all stuff (database content, indexer files, property files, associated auxiliary files and so on).
     * The deleteData parameter specifies whether data should be deleted too or not.
     */
    void delete(boolean deleteData) throws IOException;
    ...    
}
```



FileSetManager {#AdddeletesupportonStructuredGridCoverage2DReader-FileSetManager}
--------------

AFTER:



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
public interface FileSetManager {
    /** 
     * Add a file to the file set manager 
     */
    void addFile(final String filePath);
    /** 
     * Return the list of all the files currently added to the manager
     */
    List<String> list();
    /**
     * Remove a file from the manager (An implementation may also physically remove the file)
     */
    void removeFile(final String filePath);
    /**
     * Remove all the files from the manager (An implementation may also physically remove all the files)
     */
    void purge();
}
```



Usage Examples {#AdddeletesupportonStructuredGridCoverage2DReader-UsageExamples}
--------------



``` {.theme: .Confluence; .brush: .java; .gutter: .false style="font-size:12px;"}
    final File file = new File("/data/mosaic");
    StructuredGridCoverage2DReader reader = new ImageMosaicReader(file);
            
    // delete all files associated to that mosaic (granules, auxiliary files, DB entries, ...)
    reader.delete(true);
```



Documentation Changes {#AdddeletesupportonStructuredGridCoverage2DReader-DocumentationChanges}
---------------------

*list the pages effected by this proposal*

-   [Module Matrix](http://docs.codehaus.org/display/GEOTOOLS/Module+Matrix) page




