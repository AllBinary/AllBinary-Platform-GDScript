# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name VisualWaypointLayer
extends WaypointLayer

const jinterfaces_VisualWaypointLayer = " "
const jclassname_VisualWaypointLayer = "org.allbinary.game.layer.waypoint.VisualWaypointLayer"

func jfields_VisualWaypointLayer():
    return self

func jinit_VisualWaypointLayer_10(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y):
    super.jinit_WaypointLayer_10(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    self.jfields_VisualWaypointLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func createHudPaintable_0():
    var rtsLayerHudPaintable = WaypointInfoHudPaintableSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    rtsLayerHudPaintable.setBasicColorP_1(self.allBinaryGameLayerManagerP.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    rtsLayerHudPaintable.setRtsLayer_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rtsLayerHudPaintable

func getHudPaintable_0():
    var rtsLayerHudPaintable = WaypointInfoHudPaintableSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rtsLayerHudPaintable

