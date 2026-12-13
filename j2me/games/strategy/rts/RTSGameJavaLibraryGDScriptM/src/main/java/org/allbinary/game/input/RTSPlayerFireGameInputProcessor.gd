# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name RTSPlayerFireGameInputProcessor
extends RTSPlayerGameInputProcessor

const jinterfaces_RTSPlayerFireGameInputProcessor = " "
const jclassname_RTSPlayerFireGameInputProcessor = "org.allbinary.game.input.RTSPlayerFireGameInputProcessor"

func jfields_RTSPlayerFireGameInputProcessor():
    return self

func jinit_RTSPlayerFireGameInputProcessor_1(rtsPlayerGameInput):
    super.jinit_RTSPlayerGameInputProcessor_1(rtsPlayerGameInput)
    self.jfields_RTSPlayerFireGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.rtsPlayerGameInput.addForRemoval_1(gameKeyEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return

