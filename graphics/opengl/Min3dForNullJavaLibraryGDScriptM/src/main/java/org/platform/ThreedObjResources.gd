# Generated Code Do Not Modify
# package org.platform
class_name ThreedObjResources
extends JObject

const jinterfaces_ThreedObjResources = " "
const jclassname_ThreedObjResources = "org.platform.ThreedObjResources"
var hashtable = null
static var instance = null
static func jget_instance():
    jclinit_ThreedObjResources()
    return instance
static func jset_instance(value):
    jclinit_ThreedObjResources()
    instance = value
    return value

static var jclinitstate_ThreedObjResources = false
static func jclinit_ThreedObjResources():
    if jclinitstate_ThreedObjResources:
        return
    jclinitstate_ThreedObjResources = true
    instance = ThreedObjResources.new().jinit_ThreedObjResources_0()

func jfields_ThreedObjResources():
    self.hashtable = StdUtil.getInstance_0().createHashtable_0()
    return self

func jinit_ThreedObjResources_0():
    jclinit_ThreedObjResources()
    super.jinit_JObject_0()
    self.jfields_ThreedObjResources()
    return self

static func getInstance_0():
    jclinit_ThreedObjResources()
    return ThreedObjResources.instance

func get_1(resourceName):
    var resourceName2 = self.hashtable.get_1(resourceName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (resourceName2 != null):
        return resourceName2
    return resourceName

