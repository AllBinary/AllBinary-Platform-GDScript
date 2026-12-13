# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name NullRTSGameLayerPositionFinder
extends JObject

const jinterfaces_NullRTSGameLayerPositionFinder = " LayerPositionFinderInterface "
const jclassname_NullRTSGameLayerPositionFinder = "org.allbinary.game.input.form.NullRTSGameLayerPositionFinder"
static var instance = null
static func jget_instance():
    jclinit_NullRTSGameLayerPositionFinder()
    return instance
static func jset_instance(value):
    jclinit_NullRTSGameLayerPositionFinder()
    instance = value
    return value

static var jclinitstate_NullRTSGameLayerPositionFinder = false
static func jclinit_NullRTSGameLayerPositionFinder():
    if jclinitstate_NullRTSGameLayerPositionFinder:
        return
    jclinitstate_NullRTSGameLayerPositionFinder = true
    instance = NullRTSGameLayerPositionFinder.new().jinit_NullRTSGameLayerPositionFinder_0()

func jfields_NullRTSGameLayerPositionFinder():
    return self

static func getInstance_0():
    jclinit_NullRTSGameLayerPositionFinder()
    return NullRTSGameLayerPositionFinder.instance

func jinit_NullRTSGameLayerPositionFinder_0():
    jclinit_NullRTSGameLayerPositionFinder()
    super.jinit_JObject_0()
    self.jfields_NullRTSGameLayerPositionFinder()
    pass
    return self

func getLayerInterface_1(geographicMapCellPosition):
    var layerInterface = DropCellPositionHistory.getInstance_0().getLayerInterface_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return layerInterface

