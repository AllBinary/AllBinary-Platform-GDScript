# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name RTSGameLayerPositionFinder
extends JObject

const jinterfaces_RTSGameLayerPositionFinder = " LayerPositionFinderInterface "
const jclassname_RTSGameLayerPositionFinder = "org.allbinary.game.input.RTSGameLayerPositionFinder"
static var instance = null
static func jget_instance():
    jclinit_RTSGameLayerPositionFinder()
    return instance
static func jset_instance(value):
    jclinit_RTSGameLayerPositionFinder()
    instance = value
    return value

static var jclinitstate_RTSGameLayerPositionFinder = false
static func jclinit_RTSGameLayerPositionFinder():
    if jclinitstate_RTSGameLayerPositionFinder:
        return
    jclinitstate_RTSGameLayerPositionFinder = true
    instance = RTSGameLayerPositionFinder.new().jinit_RTSGameLayerPositionFinder_0()

func jfields_RTSGameLayerPositionFinder():
    return self

static func getInstance_0():
    jclinit_RTSGameLayerPositionFinder()
    return RTSGameLayerPositionFinder.instance

func jinit_RTSGameLayerPositionFinder_0():
    jclinit_RTSGameLayerPositionFinder()
    super.jinit_JObject_0()
    self.jfields_RTSGameLayerPositionFinder()
    pass
    return self

func getLayerInterface_1(geographicMapCellPosition):
    return DropCellPositionHistory.getInstance_0().getLayerInterface_1(geographicMapCellPosition)

