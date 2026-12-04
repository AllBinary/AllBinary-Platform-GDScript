# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name LayerCaptionResources
extends JObject

const jinterfaces_LayerCaptionResources = " "
const jclassname_LayerCaptionResources = "org.allbinary.game.layer.LayerCaptionResources"
var RESOURCE = "/unit_message_bubbled_box.png"
static var instance = null
static func jget_instance():
    jclinit_LayerCaptionResources()
    return instance
static func jset_instance(value):
    jclinit_LayerCaptionResources()
    instance = value
    return value

static var jclinitstate_LayerCaptionResources = false
static func jclinit_LayerCaptionResources():
    if jclinitstate_LayerCaptionResources:
        return
    jclinitstate_LayerCaptionResources = true
    instance = LayerCaptionResources.new().jinit_LayerCaptionResources_0()

func jfields_LayerCaptionResources():
    return self

static func getInstance_0():
    jclinit_LayerCaptionResources()
    return LayerCaptionResources.instance

func jinit_LayerCaptionResources_0():
    jclinit_LayerCaptionResources()
    super.jinit_JObject_0()
    self.jfields_LayerCaptionResources()
    pass
    return self

