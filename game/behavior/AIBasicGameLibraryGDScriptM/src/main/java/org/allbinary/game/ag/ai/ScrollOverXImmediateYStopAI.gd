# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
class_name ScrollOverXImmediateYStopAI
extends BasicAI

const jinterfaces_ScrollOverXImmediateYStopAI = " "
const jclassname_ScrollOverXImmediateYStopAI = "org.allbinary.game.ag.ai.ScrollOverXImmediateYStopAI"

func jfields_ScrollOverXImmediateYStopAI():
    return self

func jinit_ScrollOverXImmediateYStopAI_2(ownerLayerInterface, gameInput):
    super.jinit_BasicAI_2(ownerLayerInterface, gameInput)
    self.jfields_ScrollOverXImmediateYStopAI()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processAI_1(allBinaryLayerManager):
    var ownerLayerInterface = getOwnerLayerInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x = ownerLayerInterface.getXP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = ownerLayerInterface.getYP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x2 = ownerLayerInterface.getX2_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y2 = ownerLayerInterface.getY2_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = ownerLayerInterface.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = ownerLayerInterface.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (x2 > displayInfo.getLastWidth_0()):
        ownerLayerInterface.setPosition_3(0, y, ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (y2 > displayInfo.getLastHeight_0()):
        ownerLayerInterface.setPosition_3(x, (((int(displayInfo.getLastHeight_0() - height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (x < 0):
        ownerLayerInterface.setPosition_3((((int(displayInfo.getLastWidth_0() - width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (y < 0):
        ownerLayerInterface.setPosition_3(x, 0, ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

