# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name ResourceWaypointLayer
extends WaypointLayer

const jinterfaces_ResourceWaypointLayer = " "
const jclassname_ResourceWaypointLayer = "org.allbinary.game.layer.geological.resources.ResourceWaypointLayer"

func jfields_ResourceWaypointLayer():
    return self

func jinit_ResourceWaypointLayer_10(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y):
    super.jinit_WaypointLayer_10(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    self.jfields_ResourceWaypointLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func createHudPaintable_0():
    var rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    rtsLayerHudPaintable.setBasicColorP_1(self.allBinaryGameLayerManagerP.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    rtsLayerHudPaintable.setRtsLayer_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rtsLayerHudPaintable

func getHudPaintable_0():
    var rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rtsLayerHudPaintable

