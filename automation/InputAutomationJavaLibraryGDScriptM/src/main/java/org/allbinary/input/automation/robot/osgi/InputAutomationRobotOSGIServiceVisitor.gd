# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
class_name InputAutomationRobotOSGIServiceVisitor
extends JObject

const jinterfaces_InputAutomationRobotOSGIServiceVisitor = " OSGIServiceVisitorInterface "
const jclassname_InputAutomationRobotOSGIServiceVisitor = "org.allbinary.input.automation.robot.osgi.InputAutomationRobotOSGIServiceVisitor"
var logUtil = null
var commonStrings = null

func jfields_InputAutomationRobotOSGIServiceVisitor():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationRobotOSGIServiceVisitor_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationRobotOSGIServiceVisitor()
    pass
    return self

func visit_1_Object(anyType):
    return visit_1_OSGIServiceInterface(anyType)

func visit_1_OSGIServiceInterface(osgiServiceInterface):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "visit")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputAutomationRobotServiceInterface = osgiServiceInterface
        var inputRobotInterfaceArray = inputAutomationRobotServiceInterface.getInputRobotInterfaceArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(inputRobotInterfaceArray)):
                self.logUtil.putF_3((J.jstrs("Adding: ") + J.jstrs(inputRobotInterfaceArray[index].getName_0())), self, "visit")
                if JThrowable.any_pending and JThrowable.pending != null: break
                InputRobotFactory.getInstance_0().add_1(inputRobotInterfaceArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "visit", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

