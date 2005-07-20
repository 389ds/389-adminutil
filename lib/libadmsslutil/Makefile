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

OBJDEST=$(OBJDIR)/lib/libadmsslutil

ifeq ($(ARCH), WINNT)
  ifeq ($(DEBUG), fulld)
    LIBS=$(OBJDIR)/lib/libadmsslutild_s$(ADMSDK_SO_VERSION).lib
    SO_NAME=$(OBJDIR)/lib/libadmsslutild$(ADMSDK_SO_VERSION)
  else
    LIBS=$(OBJDIR)/lib/libadmsslutil_s$(ADMSDK_SO_VERSION).lib
    SO_NAME=$(OBJDIR)/lib/libadmsslutil$(ADMSDK_SO_VERSION)
  endif
else
  LIBS=$(OBJDIR)/lib/libadmsslutil$(ADMSDK_SO_VERSION).a
  SO_NAME=$(OBJDIR)/lib/libadmsslutil$(ADMSDK_SO_VERSION)
endif

ifeq ($(ARCH), HPUX)
 SO_LIB=$(SO_NAME)$(DLL_PRESUF).sl
else
 SO_LIB=$(SO_NAME)$(DLL_PRESUF).$(DLL_SUFFIX)
endif

include ../../nsconfig.mk

ifeq ($(ARCH), AIX)
override EXTRA_LIBS := -L.:/usr/lib/threads:/usr/lpp/xlC/lib:/usr/lib:/lib \
	-bI:/usr/lib/lowsys.exp -L. -lC_r -lC -lpthreads -lc_r -lm \
	/usr/lib/libc.a -ldl -lbsd -brtl -berok

ADM_EXPORT_FILE=$(SO_NAME)$(DLL_PRESUF).exp
endif

DEPLIBS += $(ADMSDKLINK) $(ICULINK) $(LDAPLINK) $(SVRCORELINK) $(SECURITYLINK) $(NSPRLINK)

#
# Don't build sslpset.c since the open-source SVRCORE doesn't have everything it needs
#
#OBJS=$(addprefix $(OBJDEST)/, certmgt.o secpwd.o sslerror.o admsslutil.o psetcssl.o \
#			      srvutilssl.o uginfossl.o sslpset.o $(OSOBJS))

OBJS=$(addprefix $(OBJDEST)/, certmgt.o secpwd.o sslerror.o admsslutil.o psetcssl.o \
			      srvutilssl.o uginfossl.o $(OSOBJS))

all: $(OBJDEST) $(LIBS) $(SO_LIB)


$(OBJDEST):
	echo $(LIBS)
	echo $(SO_LIB)
	mkdir -p $(OBJDEST)

$(LIBS): $(OBJS)
	rm -f $@
	$(AR) $(OBJS)
	$(RANLIB) $@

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
endif
endif

#include $(INCLUDE_DEPENDS)
