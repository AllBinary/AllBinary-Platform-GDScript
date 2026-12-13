# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name ScrollMapDownGameInputProcessor
extends ScrollMapGameInputProcessor

const jinterfaces_ScrollMapDownGameInputProcessor = " "
const jclassname_ScrollMapDownGameInputProcessor = "org.allbinary.game.input.ScrollMapDownGameInputProcessor"

func jfields_ScrollMapDownGameInputProcessor():
    return self

func jinit_ScrollMapDownGameInputProcessor_1(scrollMapPlayerGameInput):
    super.jinit_ScrollMapGameInputProcessor_1(scrollMapPlayerGameInput)
    self.jfields_ScrollMapDownGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.scrollMapPlayerGameInput.down_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

