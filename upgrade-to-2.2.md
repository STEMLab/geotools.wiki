

[Upgrade to 2.1](Upgrade-to-2.1)

**Upgrade to 2.2**

[Upgrade to 2.3](Upgrade-to-2.3)


-   [\#Removal of the Legacy Modules](Upgrade-to-2.2)
-   [\#Make your own JMapPane](Upgrade-to-2.2)

Removal of the Legacy Modules {#Upgradeto2.2-RemovaloftheLegacyModules}
=============================

The removal of the legacy modules included the loss of all the modules which depended on the legacy
georeferencing system. Most notably, this cleanup included the loss of all the classes presenting
simple GUI classes such as the popular **MapPane** swing class.

For this release, users must implement all of the GUI objects on their own without any examples.
This is unfortunate and the GeoTools team understands the importance of this code for new users.

Make your own JMapPane {#Upgradeto2.2-MakeyourownJMapPane}
======================

The user list is working on bringing this functionality back into the library, this time based on
GUI objects from the GeoWidgets project. In later versions of GeoTools you can find:

-   [MapPane](http://docs.codehaus.org/display/GEOTOOLS/MapPane)an implementation of JMapPane built
    up around the streaming renderer as an unsupported module
-   [widgets-swing-pending](http://docs.codehaus.org/display/GEOTOOLS/widgets-swing-pending) a
    pending geowidgets project that contains a much better replacements




