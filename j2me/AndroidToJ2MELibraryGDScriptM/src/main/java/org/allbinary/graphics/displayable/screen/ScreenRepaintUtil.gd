# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
class_name ScreenRepaintUtil
extends JObject

const jinterfaces_ScreenRepaintUtil = " "
const jclassname_ScreenRepaintUtil = "org.allbinary.graphics.displayable.screen.ScreenRepaintUtil"

func jfields_ScreenRepaintUtil():
    return self

func jinit_ScreenRepaintUtil_0():
    super.jinit_JObject_0()
    self.jfields_ScreenRepaintUtil()
    return self

static func repaint_1(displayable):
    var canvas = displayable
    canvas.repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

