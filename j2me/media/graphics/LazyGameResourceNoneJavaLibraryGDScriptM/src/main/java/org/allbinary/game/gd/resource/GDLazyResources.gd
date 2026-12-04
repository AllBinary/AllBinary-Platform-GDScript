# Generated Code Do Not Modify
# package org.allbinary.game.gd.resource
class_name GDLazyResources
extends JObject

const jinterfaces_GDLazyResources = " "
const jclassname_GDLazyResources = "org.allbinary.game.gd.resource.GDLazyResources"
var imageResourceWidthArray = null
var imageResourceHeightArray = null
var requiredResourcesBeforeLoadingArray = null
static var instance = null
static func jget_instance():
    jclinit_GDLazyResources()
    return instance
static func jset_instance(value):
    jclinit_GDLazyResources()
    instance = value
    return value

static var jclinitstate_GDLazyResources = false
static func jclinit_GDLazyResources():
    if jclinitstate_GDLazyResources:
        return
    jclinitstate_GDLazyResources = true
    instance = GDLazyResources.new().jinit_GDLazyResources_0()

func jfields_GDLazyResources():
    self.imageResourceWidthArray = []
    self.imageResourceHeightArray = []
    self.requiredResourcesBeforeLoadingArray = []
    return self

func jinit_GDLazyResources_0():
    jclinit_GDLazyResources()
    super.jinit_JObject_0()
    self.jfields_GDLazyResources()
    return self

static func getInstance_0():
    jclinit_GDLazyResources()
    return GDLazyResources.instance

