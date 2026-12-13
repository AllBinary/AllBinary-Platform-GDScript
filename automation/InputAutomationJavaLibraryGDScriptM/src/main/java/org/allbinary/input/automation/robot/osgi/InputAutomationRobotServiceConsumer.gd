# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
class_name InputAutomationRobotServiceConsumer
extends InputAutomationServiceConsumer

const jinterfaces_InputAutomationRobotServiceConsumer = " "
const jclassname_InputAutomationRobotServiceConsumer = "org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer"

func jfields_InputAutomationRobotServiceConsumer():
    return self

func jinit_InputAutomationRobotServiceConsumer_1(bundleContext):
    super.jinit_InputAutomationServiceConsumer_3(J.jclassof("InputAutomationRobotServiceInterface").getName_0(), bundleContext, InputAutomationRobotOSGIServiceVisitor.new().jinit_InputAutomationRobotOSGIServiceVisitor_0())
    self.jfields_InputAutomationRobotServiceConsumer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

