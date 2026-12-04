# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayerEvent
extends AllBinaryEventObject

const jinterfaces_RTSLayerEvent = " "
const jclassname_RTSLayerEvent = "org.allbinary.game.layer.RTSLayerEvent"
var rtsLayer = null

func jfields_RTSLayerEvent():
    self.rtsLayer = NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()
    return self

func jinit_RTSLayerEvent_1(rtsLayer):
    super.jinit_AllBinaryEventObject_1(rtsLayer)
    self.jfields_RTSLayerEvent()
    if JThrowable.pending != null: return self
    return self

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("RTSLayerEvent: \n")
    if JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("RTSLayer: ")
    if JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getRtsLayer_0().toString_0())
    if JThrowable.pending != null: return J.jnil()
    return stringBuffer.toString_0()

func getRtsLayer_0():
    return self.rtsLayer

func setRtsLayer_1(rtsLayer):
    self.rtsLayer = rtsLayer

