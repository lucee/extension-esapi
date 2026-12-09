<!--- 
 *
 * Copyright (c) 2014, the Railo Company LLC. All rights reserved.
 *
 * This library is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either 
 * version 2.1 of the License, or (at your option) any later version.
 * 
 * This library is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.
 * 
 * You should have received a copy of the GNU Lesser General Public 
 * License along with this library.  If not, see <http://www.gnu.org/licenses/>.
 * 
 ---><cfcomponent extends="org.lucee.cfml.test.LuceeTestCase" labels="guard">

	<!--- precompiled code (e.g. the 6.2 admin) references the old package org.lucee.extension.esapi.functions; check the OSGi bundle of the Guard implementation contains the compatibility classes --->
	<cffunction access="private" name="getGuardBundle">
		<cfset var guard = createObject("java", "org.lucee.extension.guard.functions.EncodeForHTML")>
		<cfreturn createObject("java", "org.osgi.framework.FrameworkUtil").getBundle(guard.getClass())>
	</cffunction>

	<cffunction name="testOldPackageClassesInBundle">
		<cfscript>
		var bundle = getGuardBundle();
		assertTrue(!isNull(bundle), "no OSGi bundle found for the Guard classes");
		var names = ["ESAPIDecode","ESAPIEncode","EncodeForHTML","EncodeForHTMLAttribute","SanitizeHTML","EncodeForURL"];
		for (var n in names) {
			var entry = "org/lucee/extension/esapi/functions/" & n & ".class";
			assertTrue(!isNull(bundle.getEntry(entry)), "missing " & entry & " in bundle " & bundle.getSymbolicName() & " " & bundle.getVersion());
		}
		</cfscript>
	</cffunction>

</cfcomponent>
