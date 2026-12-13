# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration
class_name InputAutomationConfigurationModuleChangeEvent
extends JObject

const jinterfaces_InputAutomationConfigurationModuleChangeEvent = " "
const jclassname_InputAutomationConfigurationModuleChangeEvent = "org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent"
var inputAutomationModuleConfiguration = null

func jfields_InputAutomationConfigurationModuleChangeEvent():
    return self

func jinit_InputAutomationConfigurationModuleChangeEvent_1(inputAutomationModuleConfiguration):
    super.jinit_JObject_0()
    self.jfields_InputAutomationConfigurationModuleChangeEvent()
    setInputAutomationModuleConfiguration_1(inputAutomationModuleConfiguration)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInputAutomationModuleConfiguration_0():
    return self.inputAutomationModuleConfiguration

func setInputAutomationModuleConfiguration_1(inputAutomationModuleConfiguration):
    self.inputAutomationModuleConfiguration = inputAutomationModuleConfiguration

