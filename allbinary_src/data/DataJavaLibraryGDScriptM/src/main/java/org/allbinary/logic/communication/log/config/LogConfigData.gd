# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
class_name LogConfigData
extends JObject

const jinterfaces_LogConfigData = " "
const jclassname_LogConfigData = "org.allbinary.logic.communication.log.config.LogConfigData"
var NAME = "LOG_CONFIG_NAME"
var DESCRIPTION = "LOG_CONFIG_DESCRIPTION"
var FILE = "LOG_CONFIG_FILE"
static var instance = null
static func jget_instance():
    jclinit_LogConfigData()
    return instance
static func jset_instance(value):
    jclinit_LogConfigData()
    instance = value
    return value

static var jclinitstate_LogConfigData = false
static func jclinit_LogConfigData():
    if jclinitstate_LogConfigData:
        return
    jclinitstate_LogConfigData = true
    instance = LogConfigData.new().jinit_LogConfigData_0()

func jfields_LogConfigData():
    return self

static func getInstance_0():
    jclinit_LogConfigData()
    return LogConfigData.instance

func jinit_LogConfigData_0():
    jclinit_LogConfigData()
    super.jinit_JObject_0()
    self.jfields_LogConfigData()
    pass
    return self

