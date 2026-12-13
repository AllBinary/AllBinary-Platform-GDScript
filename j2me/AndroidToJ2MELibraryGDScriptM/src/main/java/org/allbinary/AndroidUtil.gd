# Generated Code Do Not Modify
# package org.allbinary
class_name AndroidUtil
extends JObject

const jinterfaces_AndroidUtil = " "
const jclassname_AndroidUtil = "org.allbinary.AndroidUtil"
static var NULL_ACTIVITY = null
static func jget_NULL_ACTIVITY():
    jclinit_AndroidUtil()
    return NULL_ACTIVITY
static func jset_NULL_ACTIVITY(value):
    jclinit_AndroidUtil()
    NULL_ACTIVITY = value
    return value
static var version = 0
static func jget_version():
    jclinit_AndroidUtil()
    return version
static func jset_version(value):
    jclinit_AndroidUtil()
    version = value
    return value

static var jclinitstate_AndroidUtil = false
static func jclinit_AndroidUtil():
    if jclinitstate_AndroidUtil:
        return
    jclinitstate_AndroidUtil = true
    NULL_ACTIVITY = Activity.new().jinit_Activity_0()
    version = Integer.parseInt_1(Build.VERSION.SDK)

func jfields_AndroidUtil():
    return self

func jinit_AndroidUtil_0():
    jclinit_AndroidUtil()
    super.jinit_JObject_0()
    self.jfields_AndroidUtil()
    return self

static func isMemoryRestrictive_0():
    jclinit_AndroidUtil()
    if (AndroidUtil.version < 30):
        return true
    return false

static func isAndroid_0():
    jclinit_AndroidUtil()
    return true

