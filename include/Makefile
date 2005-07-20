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
# Makefile for netsite.h

MCOM_ROOT = ../..
MODULE=netsiteInclude

include ../nsdefs.mk

HDRDEST=$(OBJDIR)/include

NSPRDEST=$(HDRDEST)
NSPRHDRS= \
	prio.h \
	prlong.h \
	prtypes.h \
	prtime.h \
	prthread.h \
	prinrval.h \
	md/prcpucfg.h \
	obsolete/protypes.h

NSPRBINS=$(addprefix $(NSPRDEST)/, $(NSPRHDRS))

PREFIX=copyrght.h


NOSTDSTRIP=true
NOSTDDEPEND=true

HDRS=netsite.h version.h

BINS=$(addprefix $(HDRDEST)/,$(HDRS))

all: stuff nspr

strip:
depend:

include ../nsconfig.mk

ifeq ($(NSAPI_CAPABLE), true)

stuff: $(HDRDEST) $(BINS) sub-hdrs

$(HDRDEST):
	mkdir -p $(HDRDEST)

sub-hdrs:
	cd base; gmake
	cd frame; gmake

$(HDRDEST)/%.h: %.h
	cat $(PREFIX) $< > $(HDRDEST)/$*.h

else
stuff:

endif

$(NSPRDEST): 
	mkdir -p $(NSPRDEST)

$(NSPRDEST)/md: $(NSPRDEST)
	mkdir -p $(NSPRDEST)/md

$(NSPRDEST)/obsolete: $(NSPRDEST)
	mkdir -p $(NSPRDEST)/obsolete

$(NSPRDEST)/%.h: 
	cp $(NSCP_DISTDIR)/include/nspr20/pr/$*.h $(NSPRDEST)/$*.h

nspr: $(NSPRDEST)/md $(NSPRDEST)/obsolete $(NSPRBINS)
