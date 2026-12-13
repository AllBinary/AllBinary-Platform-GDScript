# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name Special4GameInputInterfaceProcessor
extends SpecialGameInputInterfaceProcessor

const jinterfaces_Special4GameInputInterfaceProcessor = " "
const jclassname_Special4GameInputInterfaceProcessor = "org.allbinary.game.layer.special.Special4GameInputInterfaceProcessor"

func jfields_Special4GameInputInterfaceProcessor():
    return self

func jinit_Special4GameInputInterfaceProcessor_1(collidableDestroyableDamageableLayer):
    super.jinit_SpecialGameInputInterfaceProcessor_1(collidableDestroyableDamageableLayer)
    self.jfields_Special4GameInputInterfaceProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.specialGameInputInterface.special4_2(allbinaryLayerManager, gameKeyEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return

