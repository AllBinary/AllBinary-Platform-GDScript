# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name ScrollMapLeftGameInputProcessor
extends ScrollMapGameInputProcessor

const jinterfaces_ScrollMapLeftGameInputProcessor = " "
const jclassname_ScrollMapLeftGameInputProcessor = "org.allbinary.game.input.ScrollMapLeftGameInputProcessor"

func jfields_ScrollMapLeftGameInputProcessor():
    return self

func jinit_ScrollMapLeftGameInputProcessor_1(scrollMapPlayerGameInput):
    super.jinit_ScrollMapGameInputProcessor_1(scrollMapPlayerGameInput)
    self.jfields_ScrollMapLeftGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.scrollMapPlayerGameInput.left_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

