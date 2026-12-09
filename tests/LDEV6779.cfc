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

	<!--- precompiled code (e.g. the 6.2 admin) references the old package org.lucee.extension.esapi.functions in bundle esapi.extension --->
	<!--- load the class through the classloader of the Guard implementation in the same bundle, works for OSGi (esapi.extension) and Maven based installs --->
	<cffunction access="private" name="loadOldPackageClass">
		<cfargument name="cn">
		<cfset var guard = createObject("java", "org.lucee.extension.guard.functions.EncodeForHTML")>
		<cfreturn guard.getClass().getClassLoader().loadClass(arguments.cn)>
	</cffunction>

	<cffunction name="testOldPackageClassesResolve">
		<cfscript>
		var names = ["ESAPIDecode","ESAPIEncode","EncodeForHTML","EncodeForHTMLAttribute","SanitizeHTML","EncodeForURL"];
		for (var n in names) {
			var cn = "org.lucee.extension.esapi.functions." & n;
			var old = loadOldPackageClass(cn);
			assertEquals(cn, old.getName());
		}
		</cfscript>
	</cffunction>

	<cffunction name="testOldEncodeForURLBehavesLikeGuard">
		<cfscript>
		var old = loadOldPackageClass("org.lucee.extension.esapi.functions.EncodeForURL").newInstance();
		assertEquals(encodeForURL("a b&c"), old.invoke(getPageContext(), ["a b&c"]));
		</cfscript>
	</cffunction>
</cfcomponent>
