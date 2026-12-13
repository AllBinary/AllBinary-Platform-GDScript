# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration
class_name InputAutomationConfigurationUtil
extends JObject

const jinterfaces_InputAutomationConfigurationUtil = " "
const jclassname_InputAutomationConfigurationUtil = "org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil"

func jfields_InputAutomationConfigurationUtil():
    return self

func jinit_InputAutomationConfigurationUtil_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationConfigurationUtil()
    pass
    return self

static func getChangeEvent_1(inputAutomationModuleInterface):
    var inputAutomationModuleConfiguration = InputAutomationModuleConfiguration.new().jinit_InputAutomationModuleConfiguration_1(inputAutomationModuleInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationModuleChangeEvent.new().jinit_InputAutomationConfigurationModuleChangeEvent_1(inputAutomationModuleConfiguration)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return inputAutomationConfigurationModuleChangeEvent

