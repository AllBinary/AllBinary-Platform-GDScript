# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
class_name InputAutomationModuleOSGIServiceVisitor
extends JObject

const jinterfaces_InputAutomationModuleOSGIServiceVisitor = " OSGIServiceVisitorInterface "
const jclassname_InputAutomationModuleOSGIServiceVisitor = "org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor"
var logUtil = null
var commonStrings = null

func jfields_InputAutomationModuleOSGIServiceVisitor():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationModuleOSGIServiceVisitor_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleOSGIServiceVisitor()
    pass
    return self

func visit_1_Object(anyType):
    return visit_1_OSGIServiceInterface(anyType)

func visit_1_OSGIServiceInterface(osgiServiceInterface):
    while true:
        var inputAutomationModuleService = osgiServiceInterface
        var inputAutomationModuleInterfaceArray = inputAutomationModuleService.getInputAutomationModuleInterfaceArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(inputAutomationModuleInterfaceArray)):
                InputAutomationJFrame.getInstance_0().onAdd_1(InputAutomationConfigurationUtil.getChangeEvent_1(inputAutomationModuleInterfaceArray[index]))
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

