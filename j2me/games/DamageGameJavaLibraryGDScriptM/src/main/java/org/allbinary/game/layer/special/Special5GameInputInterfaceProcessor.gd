# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name Special5GameInputInterfaceProcessor
extends SpecialGameInputInterfaceProcessor

const jinterfaces_Special5GameInputInterfaceProcessor = " "
const jclassname_Special5GameInputInterfaceProcessor = "org.allbinary.game.layer.special.Special5GameInputInterfaceProcessor"

func jfields_Special5GameInputInterfaceProcessor():
    return self

func jinit_Special5GameInputInterfaceProcessor_1(collidableDestroyableDamageableLayer):
    super.jinit_SpecialGameInputInterfaceProcessor_1(collidableDestroyableDamageableLayer)
    self.jfields_Special5GameInputInterfaceProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.specialGameInputInterface.special5_2(allbinaryLayerManager, gameKeyEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return

