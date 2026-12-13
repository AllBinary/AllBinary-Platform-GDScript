# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
class_name UserConfigurationData
extends JObject

const jinterfaces_UserConfigurationData = " "
const jclassname_UserConfigurationData = "org.allbinary.business.user.modules.configuration.UserConfigurationData"
static var NAME = "USER_CONFIGURATION_NAME"
static func jget_NAME():
    jclinit_UserConfigurationData()
    return NAME
static func jset_NAME(value):
    jclinit_UserConfigurationData()
    NAME = value
    return value
static var UNCRYPTED_EXTENSION = null
static func jget_UNCRYPTED_EXTENSION():
    jclinit_UserConfigurationData()
    return UNCRYPTED_EXTENSION
static func jset_UNCRYPTED_EXTENSION(value):
    jclinit_UserConfigurationData()
    UNCRYPTED_EXTENSION = value
    return value
static var ENCRYPTED_EXTENSION = null
static func jget_ENCRYPTED_EXTENSION():
    jclinit_UserConfigurationData()
    return ENCRYPTED_EXTENSION
static func jset_ENCRYPTED_EXTENSION(value):
    jclinit_UserConfigurationData()
    ENCRYPTED_EXTENSION = value
    return value

static var jclinitstate_UserConfigurationData = false
static func jclinit_UserConfigurationData():
    if jclinitstate_UserConfigurationData:
        return
    jclinitstate_UserConfigurationData = true
    UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION
    ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION

func jfields_UserConfigurationData():
    return self

func jinit_UserConfigurationData_0():
    jclinit_UserConfigurationData()
    super.jinit_JObject_0()
    self.jfields_UserConfigurationData()
    pass
    return self

