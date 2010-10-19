#                                               -*- Autoconf -*-
# Process this file with autoconf to produce a configure script.
AC_PREREQ(2.59)
AC_INIT([389-adminutil], [1.1.12], [http://bugzilla.redhat.com/])
AM_INIT_AUTOMAKE([1.9 foreign subdir-objects])
AM_MAINTAINER_MODE
AC_CANONICAL_HOST

# Checks for programs.
AC_PROG_CXX
AC_PROG_CC
AM_PROG_CC_C_O
AC_PROG_LIBTOOL

# Checks for header files.
AC_HEADER_DIRENT
AC_HEADER_STDC
AC_HEADER_SYS_WAIT
AC_CHECK_HEADERS([arpa/inet.h fcntl.h malloc.h netdb.h netinet/in.h stdlib.h string.h strings.h sys/file.h sys/socket.h sys/time.h unistd.h])

# Checks for typedefs, structures, and compiler characteristics.
AC_HEADER_STAT
AC_C_CONST
AC_HEADER_STDBOOL
AC_TYPE_UID_T
AC_TYPE_PID_T
AC_TYPE_SIZE_T
AC_HEADER_TIME
AC_STRUCT_TM

# Checks for library functions.
AC_FUNC_CHOWN
AC_FUNC_CLOSEDIR_VOID
AC_FUNC_ERROR_AT_LINE
AC_FUNC_FORK
AC_FUNC_LSTAT
AC_FUNC_LSTAT_FOLLOWS_SLASHED_SYMLINK
AC_FUNC_MALLOC
AC_FUNC_MEMCMP
AC_FUNC_MMAP
AC_TYPE_SIGNAL
AC_FUNC_STAT
AC_FUNC_STRERROR_R
AC_FUNC_STRFTIME
AC_FUNC_VPRINTF
AC_CHECK_FUNCS([setrlimit endpwent ftruncate getcwd gethostbyname inet_ntoa localtime_r memmove memset mkdir munmap putenv rmdir socket strcasecmp strchr strcspn strdup strerror strncasecmp strpbrk strrchr strstr strtol tzset])

CXXLINK_REQUIRED=0
# Deal with platform dependent defines
case $host in
  *-*-linux*)
    platform_defs="-DXP_UNIX"
    platform="linux"
    ;;
  ia64-hp-hpux*)
    platform_defs="-DXP_UNIX"
    platform="hpux"
    ;;
  hppa*-hp-hpux*)
    platform_defs="-DXP_UNIX"
    platform="hpux"
    ;;
  sparc-sun-solaris*)
    platform_defs="-DXP_UNIX"
    platform="solaris"
dnl Cstd and Crun are required to link any C++ related code (ICU)
    LIBCSTD=-lCstd
    AC_SUBST([LIBCSTD], [$LIBCSTD])
    LIBCRUN=-lCrun
    AC_SUBST([LIBCRUN], [$LIBCRUN])
    CXXLINK_REQUIRED=1
    ;;
  *)
    platform_defs=""
    platform=""
    ;;
esac
AC_SUBST([platform_defs])
AM_CONDITIONAL(CXXLINK_REQUIRED,test "$CXXLINK_REQUIRED" = 1)

AC_MSG_CHECKING(for --enable-debug)
AC_ARG_ENABLE(debug,
              AS_HELP_STRING([--enable-debug], [Enable debug features]),
[
  AC_MSG_RESULT(yes)
  debug_defs="-DLDAP_DEBUG"
],
[
  AC_MSG_RESULT(no)
  debug_defs=""
])
AC_SUBST([debug_defs])

if test -z "$enable_tests" ; then
   enable_tests=yes # default is on - --disable-tests to disable
fi
AC_MSG_CHECKING(for --enable-tests)
AC_ARG_ENABLE(tests,
              AS_HELP_STRING([--enable-tests], [Enable tests to be built (default: yes)]))
if test "$enable_tests" = "yes" ; then
  AC_MSG_RESULT(yes)
else
  AC_MSG_RESULT(no)
fi
AM_CONDITIONAL(enable_tests,test "$enable_tests" = "yes")

AC_PREFIX_DEFAULT([/opt/$PACKAGE_NAME])

# libtool automatically adds --rpath $libdir to each executable, and
# there is apparently no standard way to disable this.  Also, you cannot
# override rpath with LD_LIBRARY_PATH, so this causes problems if you have
# and old version of nss/nspr installed in the system $libdir, but you
# want to use a different one.  So we're disabling this rpath thing by
# default and adding a --enable-rpath flag if you really, really want
# to do this.
AC_MSG_CHECKING(for --enable-rpath)
enable_rpath=no
AC_ARG_ENABLE(rpath, AS_HELP_STRING([--enable-rpath], [Allow libtool to add an rpath to $libdir (default: $enable_rpath)]))
AC_MSG_RESULT($enable_rpath)

m4_include(m4/nspr.m4)
m4_include(m4/nss.m4)
m4_include(m4/openldap.m4)
m4_include(m4/mozldap.m4)
if test "$enable_tests" = "yes" ; then
m4_include(m4/sasl.m4)
fi
m4_include(m4/icu.m4)
m4_include(m4/fhs.m4)

# installation paths - by default, configure will just
# use /usr as the prefix for everything, which means
# /usr/etc and /usr/var.  FHS sez to use /etc and /var.
if test "$with_fhs" = "yes"; then
  ac_default_prefix=/usr
  prefix=$ac_default_prefix
  exec_prefix=$prefix
dnl as opposed to the default /usr/etc
  sysconfdir='/etc'
dnl as opposed to the default /usr/var
  localstatedir='/var'
fi

# write out paths for binary components
AC_SUBST(nspr_inc)
AC_SUBST(nspr_lib)
AC_SUBST(nspr_libdir)
AC_SUBST(nss_inc)
AC_SUBST(nss_lib)
AC_SUBST(nss_libdir)
AC_SUBST(ldapsdk_inc)
AC_SUBST(ldapsdk_lib)
AC_SUBST(ldapsdk_libdir)
AC_SUBST(openldap_inc)
AC_SUBST(openldap_lib)
AC_SUBST(openldap_libdir)
AC_SUBST(ol_libver)
AC_SUBST(sasl_inc)
AC_SUBST(sasl_lib)
AC_SUBST(icu_inc)
AC_SUBST(icu_lib)
AC_SUBST(icu_libdir)
AC_SUBST(icu_bin)

AM_CONDITIONAL(OPENLDAP,test "$with_openldap" = "yes")
# WINNT should be true if building on Windows system not using
# cygnus, mingw, or the like and using cmd.exe as the shell
AM_CONDITIONAL([WINNT], false)

if test "$enable_rpath" != "yes" ; then
   AC_MSG_NOTICE([Fixing libtool to remove automatic rpath to $libdir . . .])
   cp -p libtool libtool.orig
   cp -p libtool libtool.tmp
   sed -e '/^runpath_var/ d' \
       -e '/^hardcode_libdir_flag_spec/ d' \
       libtool > libtool.tmp
   cp -p libtool.tmp libtool
   rm -f libtool.tmp
fi

AC_CONFIG_FILES([Makefile 389-adminutil.pc])

AC_OUTPUT
