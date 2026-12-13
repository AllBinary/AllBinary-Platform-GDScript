# Generated Code Do Not Modify
# package org.osgi.framework
class_name Constants
extends JObject

const jinterfaces_Constants = " "
const jclassname_Constants = "org.osgi.framework.Constants"
static var BUNDLE_SYMBOLICNAME = null
static func jget_BUNDLE_SYMBOLICNAME():
    jclinit_Constants()
    return BUNDLE_SYMBOLICNAME
static func jset_BUNDLE_SYMBOLICNAME(value):
    jclinit_Constants()
    BUNDLE_SYMBOLICNAME = value
    return value

static var jclinitstate_Constants = false
static func jclinit_Constants():
    if jclinitstate_Constants:
        return
    jclinitstate_Constants = true
    BUNDLE_SYMBOLICNAME = StringUtil.getInstance_0().EMPTY_STRING

func jinit_Constants_0():
    return self

