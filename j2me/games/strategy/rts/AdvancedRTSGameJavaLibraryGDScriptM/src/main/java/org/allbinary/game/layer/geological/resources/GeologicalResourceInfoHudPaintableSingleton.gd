# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name GeologicalResourceInfoHudPaintableSingleton
extends JObject

const jinterfaces_GeologicalResourceInfoHudPaintableSingleton = " "
const jclassname_GeologicalResourceInfoHudPaintableSingleton = "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton"
static var instance = null
static func jget_instance():
    jclinit_GeologicalResourceInfoHudPaintableSingleton()
    return instance
static func jset_instance(value):
    jclinit_GeologicalResourceInfoHudPaintableSingleton()
    instance = value
    return value

static var jclinitstate_GeologicalResourceInfoHudPaintableSingleton = false
static func jclinit_GeologicalResourceInfoHudPaintableSingleton():
    if jclinitstate_GeologicalResourceInfoHudPaintableSingleton:
        return
    jclinitstate_GeologicalResourceInfoHudPaintableSingleton = true
    instance = GeologicalResourceInfoHudPaintable.new().jinit_GeologicalResourceInfoHudPaintable_0()

func jfields_GeologicalResourceInfoHudPaintableSingleton():
    return self

func jinit_GeologicalResourceInfoHudPaintableSingleton_0():
    jclinit_GeologicalResourceInfoHudPaintableSingleton()
    super.jinit_JObject_0()
    self.jfields_GeologicalResourceInfoHudPaintableSingleton()
    return self

static func getInstance_0():
    jclinit_GeologicalResourceInfoHudPaintableSingleton()
    return GeologicalResourceInfoHudPaintableSingleton.instance

