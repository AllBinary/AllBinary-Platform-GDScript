# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
class_name ScrollOverAtHalfAI
extends BasicAI

const jinterfaces_ScrollOverAtHalfAI = " "
const jclassname_ScrollOverAtHalfAI = "org.allbinary.game.ag.ai.ScrollOverAtHalfAI"

func jfields_ScrollOverAtHalfAI():
    return self

func jinit_ScrollOverAtHalfAI_2(ownerLayerInterface, gameInput):
    super.jinit_BasicAI_2(ownerLayerInterface, gameInput)
    self.jfields_ScrollOverAtHalfAI()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processAI_1(allBinaryLayerManager):
    var ownerLayerInterface = getOwnerLayerInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x = ownerLayerInterface.getXP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = ownerLayerInterface.getYP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var halfWidth = ownerLayerInterface.getHalfWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var halfHeight = ownerLayerInterface.getHalfHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var displayInfo = DisplayInfoSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (x > (((int(displayInfo.getLastWidth_0() - halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        ownerLayerInterface.setPosition_3((((int(halfWidth + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (y > (((int(displayInfo.getLastHeight_0() - halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        ownerLayerInterface.setPosition_3(x, (((int(halfHeight + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (x < (((int(-halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        ownerLayerInterface.setPosition_3((((int(displayInfo.getLastWidth_0() - halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (y < (((int(-halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        ownerLayerInterface.setPosition_3(x, (((int(displayInfo.getLastHeight_0() - halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ownerLayerInterface.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

