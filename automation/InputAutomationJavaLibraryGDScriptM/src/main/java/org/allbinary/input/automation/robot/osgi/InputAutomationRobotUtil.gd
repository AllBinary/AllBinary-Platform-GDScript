# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
class_name InputAutomationRobotUtil
extends JObject

const jinterfaces_InputAutomationRobotUtil = " "
const jclassname_InputAutomationRobotUtil = "org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil"

func jfields_InputAutomationRobotUtil():
    return self

func jinit_InputAutomationRobotUtil_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationRobotUtil()
    pass
    return self

static func getChangeEvent_1(inputRobotInterface):
    var inputAutomationRobotInterfaceWrapper = InputAutomationRobotInterfaceWrapper.new().jinit_InputAutomationRobotInterfaceWrapper_1(inputRobotInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var inputAutomationRobotChangeEvent = InputAutomationRobotChangeEvent.new().jinit_InputAutomationRobotChangeEvent_1(inputAutomationRobotInterfaceWrapper)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return inputAutomationRobotChangeEvent

