# Generated Code Do Not Modify
# package org.allbinary.input.automation.osgi
class_name InputAutomationServiceFactory
extends JObject

const jinterfaces_InputAutomationServiceFactory = " ServiceFactory "
const jclassname_InputAutomationServiceFactory = "org.allbinary.input.automation.osgi.InputAutomationServiceFactory"
var logUtil = null
var commonStrings = null
static var inputAutomationServiceFactory = null
static func jget_inputAutomationServiceFactory():
    jclinit_InputAutomationServiceFactory()
    return inputAutomationServiceFactory
static func jset_inputAutomationServiceFactory(value):
    jclinit_InputAutomationServiceFactory()
    inputAutomationServiceFactory = value
    return value

static var jclinitstate_InputAutomationServiceFactory = false
static func jclinit_InputAutomationServiceFactory():
    if jclinitstate_InputAutomationServiceFactory:
        return
    jclinitstate_InputAutomationServiceFactory = true
    inputAutomationServiceFactory = InputAutomationServiceFactory.new().jinit_InputAutomationServiceFactory_0()

func jfields_InputAutomationServiceFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationServiceFactory_0():
    jclinit_InputAutomationServiceFactory()
    super.jinit_JObject_0()
    self.jfields_InputAutomationServiceFactory()
    pass
    return self

static func getInstance_0():
    jclinit_InputAutomationServiceFactory()
    return InputAutomationServiceFactory.inputAutomationServiceFactory

func getService_2(bundle, registration):
    self.logUtil.putF_3(self.commonStrings.START, self, "getService")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return InputAutomationJFrame.getInstance_0()

func ungetService_3(bundle, registration, service):
    pass

