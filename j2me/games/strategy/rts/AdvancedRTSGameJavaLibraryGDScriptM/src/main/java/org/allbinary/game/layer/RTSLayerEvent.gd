# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayerEvent
extends AllBinaryEventObject

const jinterfaces_RTSLayerEvent = " "
const jclassname_RTSLayerEvent = "org.allbinary.game.layer.RTSLayerEvent"
var rtsLayer_pRTSLayerEvent = null

func jfields_RTSLayerEvent():
    self.rtsLayer_pRTSLayerEvent = NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()
    return self

func jinit_RTSLayerEvent_1(rtsLayer):
    super.jinit_AllBinaryEventObject_1(rtsLayer)
    self.jfields_RTSLayerEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("RTSLayerEvent: \n")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("RTSLayer: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(getRtsLayer_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func getRtsLayer_0():
    return self.rtsLayer_pRTSLayerEvent

func setRtsLayer_1(rtsLayer):
    self.rtsLayer_pRTSLayerEvent = rtsLayer

