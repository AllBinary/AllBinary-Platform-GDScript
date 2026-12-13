# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack.drop
class_name RaceTrackAdjacentDropLayerFactory
extends JObject

const jinterfaces_RaceTrackAdjacentDropLayerFactory = " "
const jclassname_RaceTrackAdjacentDropLayerFactory = "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory"
var list = null
var basicArrayListUtil = null
static var DROP_LAYER_FACTORY = null
static func jget_DROP_LAYER_FACTORY():
    jclinit_RaceTrackAdjacentDropLayerFactory()
    return DROP_LAYER_FACTORY
static func jset_DROP_LAYER_FACTORY(value):
    jclinit_RaceTrackAdjacentDropLayerFactory()
    DROP_LAYER_FACTORY = value
    return value

static var jclinitstate_RaceTrackAdjacentDropLayerFactory = false
static func jclinit_RaceTrackAdjacentDropLayerFactory():
    if jclinitstate_RaceTrackAdjacentDropLayerFactory:
        return
    jclinitstate_RaceTrackAdjacentDropLayerFactory = true
    DROP_LAYER_FACTORY = RaceTrackAdjacentDropLayerFactory.new().jinit_RaceTrackAdjacentDropLayerFactory_0()

func jfields_RaceTrackAdjacentDropLayerFactory():
    self.list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.basicArrayListUtil = BasicArrayListUtil.getInstance_0()
    return self

func jinit_RaceTrackAdjacentDropLayerFactory_0():
    jclinit_RaceTrackAdjacentDropLayerFactory()
    super.jinit_JObject_0()
    self.jfields_RaceTrackAdjacentDropLayerFactory()
    pass
    return self

func clear_0():
    self.list.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getInstance_0():
    jclinit_RaceTrackAdjacentDropLayerFactory()
    return RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY

func getSize_0():
    return self.list.size_0()

func getRandomInstance_0():
    return self.basicArrayListUtil.getRandom_1(self.list)

func add_1(layerInterfaceFactoryInterface):
    self.list.add_1(layerInterfaceFactoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

