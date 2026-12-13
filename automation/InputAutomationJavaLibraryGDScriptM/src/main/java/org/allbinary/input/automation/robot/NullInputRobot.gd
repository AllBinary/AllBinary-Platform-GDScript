# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot
class_name NullInputRobot
extends AbstractInputRobot

const jinterfaces_NullInputRobot = " InputRobotInterface "
const jclassname_NullInputRobot = "org.allbinary.input.automation.robot.NullInputRobot"
var logUtil = null
static var LIBRARY_NAME = "null"
static func jget_LIBRARY_NAME():
    return LIBRARY_NAME
static func jset_LIBRARY_NAME(value):
    LIBRARY_NAME = value
    return value
static var NAME = "NULL"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_NullInputRobot():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_NullInputRobot_0():
    super.jinit_AbstractInputRobot_1(null)
    self.jfields_NullInputRobot()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return NullInputRobot.NAME

func getHelpSet_0():
    return J.jnil()

func getMousePoint_0():
    return PointFactory.getInstance_2(0, 0)

func keyPress_1(keycode):
    self.logUtil.putF_3((J.jstrs("KeyCode: ") + J.jstr(keycode)), self, "keyPress")
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyRelease_1(keycode):
    self.logUtil.putF_3((J.jstrs("KeyCode: ") + J.jstr(keycode)), self, "keyRelease")
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMove_2(x, y):
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("X: ") + J.jstr(x))) + J.jstrs(" Y: "))) + J.jstr(y)), self, "mouseMove")
    if JThrowable.any_pending and JThrowable.pending != null: return

func mousePress_1(buttons):
    self.logUtil.putF_3((J.jstrs("Buttons: ") + J.jstr(buttons)), self, "mousePress")
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseRelease_1(buttons):
    self.logUtil.putF_3((J.jstrs("Buttons: ") + J.jstr(buttons)), self, "mouseRelease")
    if JThrowable.any_pending and JThrowable.pending != null: return

func createScreenCapture_1(screenRect):
    return J.jnil()

func delay_1(ms):
    pass

func getAutoDelay_0():
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getPixelColor_2(x, y):
    return J.jnil()

func isAutoWaitForIdle_0():
    return false

func mouseWheel_1(wheelAmt):
    pass

func setAutoDelay_1(ms):
    pass

func setAutoWaitForIdle_1(isOn):
    pass

func toString_0():
    return "DirectXWindowsInputRobot"

func waitForIdle_0():
    pass

func mouseMove_1(point):
    super.mouseMove_1(point)
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMoveToTarget_1(rectangle):
    super.mouseMoveToTarget_1(rectangle)
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMoveToTarget_3(rectangle, x, y):
    super.mouseMoveToTarget_3(rectangle, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return

