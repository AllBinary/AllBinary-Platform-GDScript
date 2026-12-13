# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
class_name InputAutomationGenericModuleServiceFactory
extends InputAutomationModuleServiceFactory

const jinterfaces_InputAutomationGenericModuleServiceFactory = " "
const jclassname_InputAutomationGenericModuleServiceFactory = "org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory"
var logUtil = null
static var inputAutomationGenericModuleServiceFactory = null
static func jget_inputAutomationGenericModuleServiceFactory():
    jclinit_InputAutomationGenericModuleServiceFactory()
    return inputAutomationGenericModuleServiceFactory
static func jset_inputAutomationGenericModuleServiceFactory(value):
    jclinit_InputAutomationGenericModuleServiceFactory()
    inputAutomationGenericModuleServiceFactory = value
    return value

static var jclinitstate_InputAutomationGenericModuleServiceFactory = false
static func jclinit_InputAutomationGenericModuleServiceFactory():
    if jclinitstate_InputAutomationGenericModuleServiceFactory:
        return
    jclinitstate_InputAutomationGenericModuleServiceFactory = true
    inputAutomationGenericModuleServiceFactory = InputAutomationGenericModuleServiceFactory.new().jinit_InputAutomationGenericModuleServiceFactory_0()

func jfields_InputAutomationGenericModuleServiceFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InputAutomationGenericModuleServiceFactory_0():
    jclinit_InputAutomationGenericModuleServiceFactory()
    super.jinit_InputAutomationModuleServiceFactory_0()
    self.jfields_InputAutomationGenericModuleServiceFactory()
    while true:
        var inputAutomationModuleInterfaceArray = J.jnewarray(1, null)
        inputAutomationModuleInterfaceArray[0] = GenericModuleFactory.new().jinit_GenericModuleFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        setInputAutomationModuleInterfaceArray_1(inputAutomationModuleInterfaceArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_InputAutomationGenericModuleServiceFactory()
    return InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory

