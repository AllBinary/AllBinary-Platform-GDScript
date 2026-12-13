# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name AdvancedRTSGameLayerPositionFinder
extends JObject

const jinterfaces_AdvancedRTSGameLayerPositionFinder = " LayerPositionFinderInterface "
const jclassname_AdvancedRTSGameLayerPositionFinder = "org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder"
static var instance = null
static func jget_instance():
    jclinit_AdvancedRTSGameLayerPositionFinder()
    return instance
static func jset_instance(value):
    jclinit_AdvancedRTSGameLayerPositionFinder()
    instance = value
    return value

static var jclinitstate_AdvancedRTSGameLayerPositionFinder = false
static func jclinit_AdvancedRTSGameLayerPositionFinder():
    if jclinitstate_AdvancedRTSGameLayerPositionFinder:
        return
    jclinitstate_AdvancedRTSGameLayerPositionFinder = true
    instance = AdvancedRTSGameLayerPositionFinder.new().jinit_AdvancedRTSGameLayerPositionFinder_0()

func jfields_AdvancedRTSGameLayerPositionFinder():
    return self

static func getInstance_0():
    jclinit_AdvancedRTSGameLayerPositionFinder()
    return AdvancedRTSGameLayerPositionFinder.instance

func jinit_AdvancedRTSGameLayerPositionFinder_0():
    jclinit_AdvancedRTSGameLayerPositionFinder()
    super.jinit_JObject_0()
    self.jfields_AdvancedRTSGameLayerPositionFinder()
    pass
    return self

func getLayerInterface_1(geographicMapCellPosition):
    var layerInterface = DropCellPositionHistory.getInstance_0().getLayerInterface_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(layerInterface, AllBinaryLayer.jget_NULL_ALLBINARY_LAYER()):
        layerInterface = WaypointCellPositionHistory.getInstance_0().getLayerInterface_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return layerInterface

