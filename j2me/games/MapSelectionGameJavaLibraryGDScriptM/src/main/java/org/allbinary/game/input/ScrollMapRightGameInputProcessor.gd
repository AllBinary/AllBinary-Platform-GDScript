# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name ScrollMapRightGameInputProcessor
extends ScrollMapGameInputProcessor

const jinterfaces_ScrollMapRightGameInputProcessor = " "
const jclassname_ScrollMapRightGameInputProcessor = "org.allbinary.game.input.ScrollMapRightGameInputProcessor"

func jfields_ScrollMapRightGameInputProcessor():
    return self

func jinit_ScrollMapRightGameInputProcessor_1(scrollMapPlayerGameInput):
    super.jinit_ScrollMapGameInputProcessor_1(scrollMapPlayerGameInput)
    self.jfields_ScrollMapRightGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.scrollMapPlayerGameInput.right_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

