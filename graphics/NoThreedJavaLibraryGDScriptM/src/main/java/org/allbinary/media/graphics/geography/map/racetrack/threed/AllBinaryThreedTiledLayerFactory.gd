# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.threed
class_name AllBinaryThreedTiledLayerFactory
extends JObject

const jinterfaces_AllBinaryThreedTiledLayerFactory = " "
const jclassname_AllBinaryThreedTiledLayerFactory = "org.allbinary.media.graphics.geography.map.racetrack.threed.AllBinaryThreedTiledLayerFactory"
static var instance = null
static func jget_instance():
    jclinit_AllBinaryThreedTiledLayerFactory()
    return instance
static func jset_instance(value):
    jclinit_AllBinaryThreedTiledLayerFactory()
    instance = value
    return value

static var jclinitstate_AllBinaryThreedTiledLayerFactory = false
static func jclinit_AllBinaryThreedTiledLayerFactory():
    if jclinitstate_AllBinaryThreedTiledLayerFactory:
        return
    jclinitstate_AllBinaryThreedTiledLayerFactory = true
    instance = AllBinaryThreedTiledLayerFactory.new().jinit_AllBinaryThreedTiledLayerFactory_0()

func jfields_AllBinaryThreedTiledLayerFactory():
    return self

func jinit_AllBinaryThreedTiledLayerFactory_0():
    jclinit_AllBinaryThreedTiledLayerFactory()
    super.jinit_JObject_0()
    self.jfields_AllBinaryThreedTiledLayerFactory()
    return self

static func getInstance_0():
    jclinit_AllBinaryThreedTiledLayerFactory()
    return AllBinaryThreedTiledLayerFactory.instance

func getInstance_2(raceTrackInfo, raceTrackData):
    JThrowable.jraise(Exception.new().jinit_Exception_1("No Threed"))
    return J.jnil()

