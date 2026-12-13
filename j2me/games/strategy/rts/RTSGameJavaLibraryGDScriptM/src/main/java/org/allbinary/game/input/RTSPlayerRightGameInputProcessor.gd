# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name RTSPlayerRightGameInputProcessor
extends RTSPlayerGameInputProcessor

const jinterfaces_RTSPlayerRightGameInputProcessor = " "
const jclassname_RTSPlayerRightGameInputProcessor = "org.allbinary.game.input.RTSPlayerRightGameInputProcessor"

func jfields_RTSPlayerRightGameInputProcessor():
    return self

func jinit_RTSPlayerRightGameInputProcessor_1(rtsPlayerGameInput):
    super.jinit_RTSPlayerGameInputProcessor_1(rtsPlayerGameInput)
    self.jfields_RTSPlayerRightGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.rtsPlayerGameInput.right_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

