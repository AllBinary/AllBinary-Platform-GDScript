# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name PlayerOwnedRTSLayers
extends JObject

const jinterfaces_PlayerOwnedRTSLayers = " "
const jclassname_PlayerOwnedRTSLayers = "org.allbinary.game.layer.PlayerOwnedRTSLayers"
var rtsLayerList = null

func jfields_PlayerOwnedRTSLayers():
    self.rtsLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_PlayerOwnedRTSLayers_0():
    super.jinit_JObject_0()
    self.jfields_PlayerOwnedRTSLayers()
    return self

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("All: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(self.rtsLayerList.size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

