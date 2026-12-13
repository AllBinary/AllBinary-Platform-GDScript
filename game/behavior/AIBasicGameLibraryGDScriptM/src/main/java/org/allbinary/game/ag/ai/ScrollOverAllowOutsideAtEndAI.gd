# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
class_name ScrollOverAllowOutsideAtEndAI
extends BasicAI

const jinterfaces_ScrollOverAllowOutsideAtEndAI = " "
const jclassname_ScrollOverAllowOutsideAtEndAI = "org.allbinary.game.ag.ai.ScrollOverAllowOutsideAtEndAI"

func jfields_ScrollOverAllowOutsideAtEndAI():
    return self

func jinit_ScrollOverAllowOutsideAtEndAI_2(ownerLayerInterface, gameInput):
    super.jinit_BasicAI_2(ownerLayerInterface, gameInput)
    self.jfields_ScrollOverAllowOutsideAtEndAI()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processAI_1(allBinaryLayerManager):
    var ownerLayerInterface = getOwnerLayerInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x = ownerLayerInterface.getXP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = ownerLayerInterface.getYP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = ownerLayerInterface.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = ownerLayerInterface.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (x > displayInfo.getLastWidth_0()):
        ownerLayerInterface.setPosition_3((((int(-width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (y > displayInfo.getLastHeight_0()):
        ownerLayerInterface.setPosition_3(x, (((int(-height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (x < (((int(-width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        ownerLayerInterface.setPosition_3((((int(displayInfo.getLastWidth_0() + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (y < (((int(-height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        ownerLayerInterface.setPosition_3(x, (((int(displayInfo.getLastHeight_0() + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

