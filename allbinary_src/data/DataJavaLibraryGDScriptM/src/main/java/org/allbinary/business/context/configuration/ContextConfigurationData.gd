# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
class_name ContextConfigurationData
extends JObject

const jinterfaces_ContextConfigurationData = " "
const jclassname_ContextConfigurationData = "org.allbinary.business.context.configuration.ContextConfigurationData"
var NAME = "CONTEXT_CONFIGURATION_NAME"
var UNCRYPTED_EXTENSION = null
var ENCRYPTED_EXTENSION = null
static var instance = null
static func jget_instance():
    jclinit_ContextConfigurationData()
    return instance
static func jset_instance(value):
    jclinit_ContextConfigurationData()
    instance = value
    return value

static var jclinitstate_ContextConfigurationData = false
static func jclinit_ContextConfigurationData():
    if jclinitstate_ContextConfigurationData:
        return
    jclinitstate_ContextConfigurationData = true
    instance = ContextConfigurationData.new().jinit_ContextConfigurationData_0()

func jfields_ContextConfigurationData():
    self.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION
    self.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION
    return self

static func getInstance_0():
    jclinit_ContextConfigurationData()
    return ContextConfigurationData.instance

func jinit_ContextConfigurationData_0():
    jclinit_ContextConfigurationData()
    super.jinit_JObject_0()
    self.jfields_ContextConfigurationData()
    pass
    return self

