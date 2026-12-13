# Generated Code Do Not Modify
# package org.allbinary.input.automation
class_name AbstractInputRobot
extends JObject

const jinterfaces_AbstractInputRobot = " "
const jclassname_AbstractInputRobot = "org.allbinary.input.automation.AbstractInputRobot"
var logUtil = null
var helpSet = null

func jfields_AbstractInputRobot():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AbstractInputRobot_1(helpSet):
    super.jinit_JObject_0()
    self.jfields_AbstractInputRobot()
    setHelpSet_1(helpSet)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getHelpSet_0():
    return self.helpSet

func mouseMove_1(point):
    mouseMove_2(point.x, point.y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Moved Mouse To: x: ") + J.jstr(point.x))) + J.jstrs(" y: "))) + J.jstr(point.y)), self, "moveMouse")
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMoveToTarget_3(rectangle, x, y):
    var point = PointHelper.getCenterPoint_1(rectangle)
    if JThrowable.any_pending and JThrowable.pending != null: return
    mouseMove_2((point.x + x), (point.y + y))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Moved Mouse To: x: ") + J.jstr(point.x))) + J.jstrs(" y: "))) + J.jstr(point.y))) + J.jstrs(" in the middle of: "))) + J.jstr(rectangle)), self, "moveMouseToTarget")
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMoveToTarget_1(rectangle):
    mouseMoveToTarget_3(rectangle, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMove_2(x, y):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func setHelpSet_1(helpSet):
    self.helpSet = helpSet

