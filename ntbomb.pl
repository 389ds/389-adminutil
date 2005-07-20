# BEGIN COPYRIGHT BLOCK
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
$NSDEFS_FILE=$ARGV[0];
$PRODINFO_NAME=$ARGV[1];
$BOMB_VALUE=`grep '^BOMB=' $NSDEFS_FILE | cut -f3 -d=`;

open(PRODINFO_FILE, ">$PRODINFO_NAME"); 
if($BOMB_VALUE eq "") {
    print PRODINFO_FILE "\r\n";
} elsif($BOMB_VALUE eq "\n") {
    print PRODINFO_FILE "\r\n";
} else {
    print PRODINFO_FILE "Expires $BOMB_VALUE";
}
