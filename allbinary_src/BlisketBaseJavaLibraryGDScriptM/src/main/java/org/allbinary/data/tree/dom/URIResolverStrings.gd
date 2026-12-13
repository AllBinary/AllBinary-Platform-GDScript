# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name URIResolverStrings
extends JObject

const jinterfaces_URIResolverStrings = " "
const jclassname_URIResolverStrings = "org.allbinary.data.tree.dom.URIResolverStrings"
var IMPORT_URL = "/{import url}"
var ATTEMPT = "attempt to use xsl:import: href="
var BASE = "\nBase= "
var NEW_PATH = "\nNew path= "
var NOTE = "\nNote: "
var URL_GLOBAL = " is a urlglobal"
var REQUIRED_EXTENSION = "\nRequired Extension: "
var RESOLVE = "resolve"
static var instance = null
static func jget_instance():
    jclinit_URIResolverStrings()
    return instance
static func jset_instance(value):
    jclinit_URIResolverStrings()
    instance = value
    return value

static var jclinitstate_URIResolverStrings = false
static func jclinit_URIResolverStrings():
    if jclinitstate_URIResolverStrings:
        return
    jclinitstate_URIResolverStrings = true
    instance = URIResolverStrings.new().jinit_URIResolverStrings_0()

func jfields_URIResolverStrings():
    return self

func jinit_URIResolverStrings_0():
    jclinit_URIResolverStrings()
    super.jinit_JObject_0()
    self.jfields_URIResolverStrings()
    return self

static func getInstance_0():
    jclinit_URIResolverStrings()
    return URIResolverStrings.instance

