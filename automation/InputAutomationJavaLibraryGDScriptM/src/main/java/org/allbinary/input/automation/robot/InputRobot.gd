# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot
class_name InputRobot
extends JObject

const jinterfaces_InputRobot = " InputRobotInterface "
const jclassname_InputRobot = "org.allbinary.input.automation.robot.InputRobot"
var logUtil = null
var robot = null
static var NAME = "Java Robot"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_InputRobot():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InputRobot_1(graphicsDevice):
    super.jinit_JObject_0()
    self.jfields_InputRobot()
    self.robot = Robot.new().jinit_Robot_1(graphicsDevice)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return InputRobot.NAME

func getHelpSet_0():
    return J.jnil()

func getMousePoint_0():
    var point = MouseInfo.getPointerInfo_0().getLocation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return point

func mouseMoveToTarget_3(rectangle, x, y):
    var point = PointHelper.getCenterPoint_1(rectangle)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.robot.mouseMove_2((point.x + x), (point.y + y))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var message = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Moved Mouse To: x: ").appendint_1(point.x).append_1(" y: ").appendint_1(point.y).append_1(" in the middle of: ").append_1(StringUtil.getInstance_0().toString_1(rectangle)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(message, self, "moveMouseToTarget")
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMove_1(point):
    mouseMove_2_int_int(point.x, point.y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMove_2_int_int(x, y):
    self.robot.mouseMove_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var message = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Moved Mouse To: x: ").appendint_1(x).append_1(" y: ").appendint_1(y))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(message, self, "moveMouse")
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMoveToTarget_1(rectangle):
    mouseMoveToTarget_3(rectangle, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func createScreenCapture_1(screenRect):
    return self.robot.createScreenCapture_1(screenRect)

func delay_1(ms):
    self.robot.delay_1(ms)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAutoDelay_0():
    return self.robot.getAutoDelay_0()

func getPixelColor_2(x, y):
    return self.robot.getPixelColor_2(x, y)

func isAutoWaitForIdle_0():
    return self.robot.isAutoWaitForIdle_0()

func keyPress_1(keycode):
    self.robot.keyPress_1(keycode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyRelease_1(keycode):
    self.robot.keyRelease_1(keycode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMove_2_Integer_Integer(x, y):
    self.robot.mouseMove_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func mousePress_1(buttons):
    self.robot.mousePress_1(buttons)
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseRelease_1(buttons):
    self.robot.mouseRelease_1(buttons)
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseWheel_1(wheelAmt):
    self.robot.mouseWheel_1(wheelAmt)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAutoDelay_1(ms):
    self.robot.setAutoDelay_1(ms)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAutoWaitForIdle_1(isOn):
    self.robot.setAutoWaitForIdle_1(isOn)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    return J.d_toString_0(self.robot)

func waitForIdle_0():
    self.robot.waitForIdle_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func on_0():
    pass

func off_0():
    pass

