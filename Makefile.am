# look for included m4 files in the ./m4/ directory
ACLOCAL_AMFLAGS = -I m4

LIBCSTD=@LIBCSTD@
LIBCRUN=@LIBCRUN@

#------------------------
# Compiler Flags
#------------------------
BUILDNUM := $(shell perl $(srcdir)/buildnum.pl)
PLATFORM_DEFINES = @platform_defs@
DEBUG_DEFINES = @debug_defs@
ADMINUTIL_DEFINES = -DADMSDK_BUILDNUM=$(BUILDNUM) -DPROPERTYDIR="\"$(pkgdatadir)\"" -DNET_SSL
ADMINUTIL_INCLUDES = -I$(srcdir)/include
AM_CPPFLAGS = $(PLATFORM_DEFINES) $(DEBUG_DEFINES) $(ADMINUTIL_DEFINES) $(ADMINUTIL_INCLUDES)

#------------------------
# Linker Flags
#------------------------
NSPR_LINK = @nspr_lib@ -lplc4 -lplds4 -lnspr4
NSS_LINK = @nss_lib@ -lssl3 -lnss3 -lsoftokn3
LDAPSDK_LINK = @ldapsdk_lib@ -lssldap60 -lldap60 -lprldap60 -lldif60
if enable_tests
SASL_LINK = @sasl_lib@ -lsasl2
endif
ICU_LINK = @icu_lib@ -licui18n -licuuc -licudata $(LIBCSTD) $(LIBCRUN)

#------------------------
# Build Products
#------------------------
lib_LTLIBRARIES = libadminutil.la libadmsslutil.la
pkgdata_DATA = root.res en.res en_US.res

# this is just a dummy to make automake define
# the CXXLINK macro
if CXXLINK_REQUIRED
noinst_PROGRAMS = dummy
dummy_SOURCES = lib/dummy.cpp
dummy_LINK = $(CXXLINK)
endif

if enable_tests
check_PROGRAMS = retrieveSIE retrieveSIEssl psetread psetreadssl psetwrite
TESTS = retrieveSIE retrieveSIEssl psetread psetreadssl psetwrite

TEST_CPPFLAGS = $(AM_CPPFLAGS) -I$(srcdir)/include @nss_inc@ @nspr_inc@ @ldapsdk_inc@ @icu_inc@
TEST_LDADD = libadmsslutil.la libadminutil.la $(NSPR_LINK) $(NSS_LINK) $(LDAPSDK_LINK) $(SASL_LINK) $(ICU_LINK)

retrieveSIE_SOURCES = tests/retrieveSIE.c
retrieveSIE_CPPFLAGS = $(TEST_CPPFLAGS)
retrieveSIE_LDADD = $(TEST_LDADD)

retrieveSIEssl_SOURCES = tests/retrieveSIEssl.c
retrieveSIEssl_CPPFLAGS = $(TEST_CPPFLAGS)
retrieveSIEssl_LDADD = $(TEST_LDADD)

psetread_SOURCES = tests/psetread.c
psetread_CPPFLAGS = $(TEST_CPPFLAGS)
psetread_LDADD = $(TEST_LDADD)

psetreadssl_SOURCES = tests/psetreadssl.c
psetreadssl_CPPFLAGS = $(TEST_CPPFLAGS)
psetreadssl_LDADD = $(TEST_LDADD)

psetwrite_SOURCES = tests/psetwrite.c
psetwrite_CPPFLAGS = $(TEST_CPPFLAGS)
psetwrite_LDADD = $(TEST_LDADD)
endif

#------------------------
# Installed Files
#------------------------
adminincdir=$(includedir)/libadminutil
admsslincdir=$(includedir)/libadmsslutil

admininc_DATA = $(srcdir)/include/libadminutil/admutil.h \
	$(srcdir)/include/libadminutil/distadm.h \
	$(srcdir)/include/libadminutil/prodinfo.h \
	$(srcdir)/include/libadminutil/psetc.h \
	$(srcdir)/include/libadminutil/resource.h \
	$(srcdir)/include/libadminutil/srvutil.h

admsslinc_DATA = $(srcdir)/include/libadmsslutil/admsslutil.h \
	$(srcdir)/include/libadmsslutil/certmgt.h \
	$(srcdir)/include/libadmsslutil/psetcssl.h \
	$(srcdir)/include/libadmsslutil/SECerrs.h \
	$(srcdir)/include/libadmsslutil/srvutilssl.h \
	$(srcdir)/include/libadmsslutil/SSLerrs.h

pkgconfigdir= $(libdir)/pkgconfig
pkgconfig_DATA= $(PACKAGE_NAME).pc

#////////////////////////////////////////////////////////////////
#
#   Resource Strings
#
#////////////////////////////////////////////////////////////////
root.res: lib/libadminutil/genrb_wrapper
	sh lib/libadminutil/genrb_wrapper -s$(srcdir)/lib/libadminutil -d. \
	--encoding ISO_8859-1 lib$(PACKAGE_NAME).properties

en.res en_US.res: root.res
	cp $< $@

#////////////////////////////////////////////////////////////////
#
#   Dynamic Libraries
#
#////////////////////////////////////////////////////////////////

#------------------------
# libadminutil
#------------------------
libadminutil_la_SOURCES = lib/libadminutil/acclanglist.c \
	lib/libadminutil/admutil.c \
	lib/libadminutil/distadm.c \
	lib/libadminutil/errRpt.c \
	lib/libadminutil/form_post.c \
	lib/libadminutil/psetc.c \
	lib/libadminutil/resource.c \
	lib/libadminutil/srvutil.c \
	lib/libadminutil/strlist.c \
	lib/libadminutil/uginfo.c

libadminutil_la_CPPFLAGS =  $(AM_CPPFLAGS) @nspr_inc@ @ldapsdk_inc@ @icu_inc@
libadminutil_la_LIBADD =  $(NSPR_LINK) $(NSS_LINK) $(LDAPSDK_LINK) $(SASL_LINK) $(ICU_LINK)
libadminutil_la_LDFLAGS = -version-number $(subst .,:,$(PACKAGE_VERSION))
if CXXLINK_REQUIRED
libadminutil_la_LINK = $(CXXLINK)
else
libadminutil_la_LINK = $(LINK)
endif

#------------------------
# libadmsslutil
#------------------------
libadmsslutil_la_SOURCES = lib/libadmsslutil/admsslutil.c \
	lib/libadmsslutil/certmgt.c \
	lib/libadmsslutil/psetcssl.c \
	lib/libadmsslutil/secpwd.c \
	lib/libadmsslutil/srvutilssl.c \
	lib/libadmsslutil/sslerror.c \
	lib/libadmsslutil/uginfossl.c

libadmsslutil_la_CPPFLAGS = $(AM_CPPFLAGS) @nss_inc@ @nspr_inc@ @ldapsdk_inc@ @icu_inc@
libadmsslutil_la_LIBADD = libadminutil.la $(NSPR_LINK) $(NSS_LINK) $(LDAPSDK_LINK) $(SASL_LINK) $(ICU_LINK)
libadmsslutil_la_LDFLAGS = -version-number $(subst .,:,$(PACKAGE_VERSION))
if CXXLINK_REQUIRED
libadmsslutil_la_LINK = $(CXXLINK)
else
libadmsslutil_la_LINK = $(LINK)
endif
