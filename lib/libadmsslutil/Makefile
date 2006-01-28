#
# BEGIN COPYRIGHT BLOCK
# Copyright (C) 2001 Sun Microsystems, Inc.  Used by permission.
# Copyright (C) 2005 Red Hat, Inc.
# All rights reserved.
# 
# This library is free software; you can redistribute it and/or
# modify it under the terms of the GNU Lesser General Public
# License as published by the Free Software Foundation version
# 2.1 of the License.
#                                                                                  
# This library is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# Lesser General Public License for more details.
#                                                                                  
# You should have received a copy of the GNU Lesser General Public
# License along with this library; if not, write to the Free Software
# Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
# END COPYRIGHT BLOCK
#
# The adminutil libraries

BUILD_ROOT=../..

MODULE=LibAdmSSLUtil
MODULE_CFLAGS=

include ../../nsdefs.mk

OBJLIBDIR=$(OBJDIR)/lib
OBJDEST=$(OBJLIBDIR)/libadmsslutil

ifeq ($(ARCH), WINNT)
  ifeq ($(DEBUG), fulld)
    LIBS=$(OBJLIBDIR)/libadmsslutild_s$(ADMSDK_SO_VERSION).lib
    SO_NAME=libadmsslutild
  else
    LIBS=$(OBJLIBDIR)/libadmsslutil_s$(ADMSDK_SO_VERSION).lib
    SO_NAME=libadmsslutil
  endif
else
  LIBS=$(OBJLIBDIR)/libadmsslutil-$(ADMSDK_SO_DOTVERSION).a
  SO_NAME=libadmsslutil
endif

include ../../nsconfig.mk

SO_COREEXT:=$(DLL_PRESUF).$(DLL_SUFFIX)
SO_EXT:=$(SO_COREEXT).$(ADMSDK_SO_DOTVERSION)
SO_LIB:=$(OBJLIBDIR)/$(SO_NAME)$(SO_EXT)

ifeq ($(ARCH), AIX)
override EXTRA_LIBS := -L.:/usr/lib/threads:/usr/lpp/xlC/lib:/usr/lib:/lib \
	-bI:/usr/lib/lowsys.exp -L. -lC_r -lC -lpthreads -lc_r -lm \
	/usr/lib/libc.a -ldl -lbsd -brtl -berok

ADM_EXPORT_FILE=$(OBJLIBDIR)/$(SO_NAME)$(DLL_PRESUF).exp
endif

DEPLIBS += $(ADMSDKLINK) $(ICULINK) $(LDAPLINK) $(SVRCORELINK) $(SECURITYLINK) $(NSPRLINK) $(EXTRA_LIBS)

#
# Don't build sslpset.c since the open-source SVRCORE doesn't have everything it needs
#
#OBJS=$(addprefix $(OBJDEST)/, certmgt.o secpwd.o sslerror.o admsslutil.o psetcssl.o \
#			      srvutilssl.o uginfossl.o sslpset.o $(OSOBJS))

OBJS=$(addprefix $(OBJDEST)/, certmgt.o secpwd.o sslerror.o admsslutil.o psetcssl.o \
			      srvutilssl.o uginfossl.o $(OSOBJS))

all: $(OBJDEST) $(SO_LIB)


$(OBJDEST):
	echo $(SO_LIB)
	mkdir -p $(OBJDEST)

# stop building static libraries
#$(LIBS): $(OBJS)
#	rm -f $@
#	$(AR) $(OBJS)
#	$(RANLIB) $@

ifeq ($(ARCH), AIX)
$(SO_LIB): $(OBJS)
	nm -B -C -g $(OBJS) \
			| awk '/ [T,D,B] / {print $$3}' \
			| sed -e 's/^\.//' \
			| sort -u > $(ADM_EXPORT_FILE)
	$(LD) $(DLL_LDFLAGS) -o $(SO_LIB) -bE:$(ADM_EXPORT_FILE) \
                        $(OBJS) \
			$(DEPLIBS) $(EXTRA_LIBS)
else
ifeq ($(ARCH), WINNT)
$(SO_LIB): $(OBJDEST)/dllVersionInfo.res $(OBJS)
	rm -f $@
	$(PURIFY) $(LINK_DLL) $(DEPLIBS) $(OBJDEST)/dllVersionInfo.res $(OBJS) $(EXTRA_LIBS)
	echo $(SO_LIB) finished
else
$(SO_LIB): $(OBJS)
	rm -f $@
	$(LINK_DLL) $(OBJS) $(DEPLIBS)
	cd $(OBJLIBDIR); ln -s $(SO_NAME)$(SO_EXT) $(SO_NAME)$(SO_COREEXT)
	cd $(OBJLIBDIR); ln -s $(SO_NAME)$(SO_EXT) $(SO_NAME)$(SO_COREEXT).$(ADMSDK_SO_MAJORVERSION)
endif
endif

#include $(INCLUDE_DEPENDS)
