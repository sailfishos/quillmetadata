TEMPLATE = subdirs

DEPENDPATH += .
INCLUDEPATH += .

CONFIG += ordered

SUBDIRS += ut_metadata \
	    ut_regions

tests_xml.target = tests.xml
tests_xml.depends = $$PWD/tests.xml.in
tests_xml.commands = sed -e "s:@QT_MAJOR_VERSION@:$${QT_MAJOR_VERSION}:g" $< > $@
tests_xml.CONFIG += no_check_exist

QMAKE_EXTRA_TARGETS = tests_xml
QMAKE_CLEAN += $$tests_xml.target
PRE_TARGETDEPS += $$tests_xml.target

tests_xml_install.files = tests.xml
tests_xml_install.path  = $$(DESTDIR)/opt/tests/libquillmetadata-qt$${QT_MAJOR_VERSION}/
tests_xml_install.CONFIG += no_check_exist
tests_xml_install.depends = tests_xml

images.files += images/exif.jpg
images.files += images/xmp.jpg
images.files += images/iptc.jpg
images.files += images/gps.jpg
images.files += images/mnaa.jpg

images.path  = $${tests_xml_install.path}/images/

INSTALLS = tests_xml_install images
