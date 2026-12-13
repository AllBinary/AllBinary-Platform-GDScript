# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
class_name InputAutomationModuleServiceFactory
extends JObject

const jinterfaces_InputAutomationModuleServiceFactory = " ServiceFactory "
const jclassname_InputAutomationModuleServiceFactory = "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory"
var logUtil = null
var commonStrings = null
var inputAutomationModuleInterfaceArray = null

func jfields_InputAutomationModuleServiceFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationModuleServiceFactory_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleServiceFactory()
    pass
    return self

func getService_2(bundle, registration):
    self.logUtil.putF_3(self.commonStrings.START, self, "getService")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return InputAutomationModuleService.new().jinit_InputAutomationModuleService_1(getInputAutomationModuleInterfaceArray_0())

func ungetService_3(bundle, registration, service):
    pass

func getInputAutomationModuleInterfaceArray_0():
    return self.inputAutomationModuleInterfaceArray

func setInputAutomationModuleInterfaceArray_1(inputAutomationModuleInterfaceArray):
    self.inputAutomationModuleInterfaceArray = inputAutomationModuleInterfaceArray

