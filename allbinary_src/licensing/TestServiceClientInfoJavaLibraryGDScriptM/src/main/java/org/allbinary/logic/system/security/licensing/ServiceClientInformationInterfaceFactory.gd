# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name ServiceClientInformationInterfaceFactory
extends JObject

const jinterfaces_ServiceClientInformationInterfaceFactory = " "
const jclassname_ServiceClientInformationInterfaceFactory = "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"
static var instance = null
static func jget_instance():
    jclinit_ServiceClientInformationInterfaceFactory()
    return instance
static func jset_instance(value):
    jclinit_ServiceClientInformationInterfaceFactory()
    instance = value
    return value

static var jclinitstate_ServiceClientInformationInterfaceFactory = false
static func jclinit_ServiceClientInformationInterfaceFactory():
    if jclinitstate_ServiceClientInformationInterfaceFactory:
        return
    jclinitstate_ServiceClientInformationInterfaceFactory = true
    instance = TestClientInformation.new().jinit_TestClientInformation_0()

func jfields_ServiceClientInformationInterfaceFactory():
    return self

func jinit_ServiceClientInformationInterfaceFactory_0():
    jclinit_ServiceClientInformationInterfaceFactory()
    super.jinit_JObject_0()
    self.jfields_ServiceClientInformationInterfaceFactory()
    return self

static func getInstance_0():
    jclinit_ServiceClientInformationInterfaceFactory()
    return ServiceClientInformationInterfaceFactory.instance

