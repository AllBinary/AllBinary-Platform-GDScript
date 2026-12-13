# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name InputAutomationClientInformationFactory
extends JObject

const jinterfaces_InputAutomationClientInformationFactory = " "
const jclassname_InputAutomationClientInformationFactory = "org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory"
static var instance = null
static func jget_instance():
    jclinit_InputAutomationClientInformationFactory()
    return instance
static func jset_instance(value):
    jclinit_InputAutomationClientInformationFactory()
    instance = value
    return value

static var jclinitstate_InputAutomationClientInformationFactory = false
static func jclinit_InputAutomationClientInformationFactory():
    if jclinitstate_InputAutomationClientInformationFactory:
        return
    jclinitstate_InputAutomationClientInformationFactory = true
    instance = InputAutomationClientInformation.new().jinit_InputAutomationClientInformation_0()

func jfields_InputAutomationClientInformationFactory():
    return self

func jinit_InputAutomationClientInformationFactory_0():
    jclinit_InputAutomationClientInformationFactory()
    super.jinit_JObject_0()
    self.jfields_InputAutomationClientInformationFactory()
    return self

static func getInstance_0():
    jclinit_InputAutomationClientInformationFactory()
    return InputAutomationClientInformationFactory.instance

