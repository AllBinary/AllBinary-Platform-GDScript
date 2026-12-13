# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name ScrollMapUpGameInputProcessor
extends ScrollMapGameInputProcessor

const jinterfaces_ScrollMapUpGameInputProcessor = " "
const jclassname_ScrollMapUpGameInputProcessor = "org.allbinary.game.input.ScrollMapUpGameInputProcessor"

func jfields_ScrollMapUpGameInputProcessor():
    return self

func jinit_ScrollMapUpGameInputProcessor_1(scrollMapPlayerGameInput):
    super.jinit_ScrollMapGameInputProcessor_1(scrollMapPlayerGameInput)
    self.jfields_ScrollMapUpGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.scrollMapPlayerGameInput.up_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

