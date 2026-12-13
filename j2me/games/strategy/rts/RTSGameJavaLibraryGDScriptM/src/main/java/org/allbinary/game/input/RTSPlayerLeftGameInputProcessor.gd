# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name RTSPlayerLeftGameInputProcessor
extends RTSPlayerGameInputProcessor

const jinterfaces_RTSPlayerLeftGameInputProcessor = " "
const jclassname_RTSPlayerLeftGameInputProcessor = "org.allbinary.game.input.RTSPlayerLeftGameInputProcessor"

func jfields_RTSPlayerLeftGameInputProcessor():
    return self

func jinit_RTSPlayerLeftGameInputProcessor_1(rtsPlayerGameInput):
    super.jinit_RTSPlayerGameInputProcessor_1(rtsPlayerGameInput)
    self.jfields_RTSPlayerLeftGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.rtsPlayerGameInput.left_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

