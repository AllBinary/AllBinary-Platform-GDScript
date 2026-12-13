# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
class_name LogConfigTypeData
extends JObject

const jinterfaces_LogConfigTypeData = " "
const jclassname_LogConfigTypeData = "org.allbinary.logic.communication.log.config.type.LogConfigTypeData"
var NAME = "LOG_CONFIG_TYPE_NAME"
var DESCRIPTION = "LOG_CONFIG_TYPE_DESCRIPTION"
static var instance = null
static func jget_instance():
    jclinit_LogConfigTypeData()
    return instance
static func jset_instance(value):
    jclinit_LogConfigTypeData()
    instance = value
    return value

static var jclinitstate_LogConfigTypeData = false
static func jclinit_LogConfigTypeData():
    if jclinitstate_LogConfigTypeData:
        return
    jclinitstate_LogConfigTypeData = true
    instance = LogConfigTypeData.new().jinit_LogConfigTypeData_0()

func jfields_LogConfigTypeData():
    return self

static func getInstance_0():
    jclinit_LogConfigTypeData()
    return LogConfigTypeData.instance

func jinit_LogConfigTypeData_0():
    jclinit_LogConfigTypeData()
    super.jinit_JObject_0()
    self.jfields_LogConfigTypeData()
    pass
    return self

