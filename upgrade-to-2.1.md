

[Upgrade to 2.0](Upgrade-to-2.0)

**Upgrade to 2.1**

[Upgrade to 2.2](Upgrade-to-2.2)


-   [\#Implementation of the CRS based georeferencing system](Upgrade-to-2.1)
-   [\#Deprecation of all classes still using the older CS system into the legacy
    module](Upgrade-to-2.1)

Implementation of the CRS based georeferencing system {#Upgradeto2.1-ImplementationoftheCRSbasedgeoreferencingsystem}
=====================================================

A new georeferencing system was implemented in response to the migration of the OGC georeferencing
standard towards the standard developed by ISO. All existing user code involving coordinate
transformation used these deprecated methods.

Deprecation of all classes still using the older CS system into the legacy module {#Upgradeto2.1-DeprecationofallclassesstillusingtheolderCSsystemintothelegacymodule}
=================================================================================

Most significantly this includes the StyleMapPane class; please make migration plans now - or
volunteer to help produce a replacement.




