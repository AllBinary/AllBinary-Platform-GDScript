# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
class_name LogConfigTypesData
extends JObject

const jinterfaces_LogConfigTypesData = " "
const jclassname_LogConfigTypesData = "org.allbinary.logic.communication.log.config.type.LogConfigTypesData"
var NAME = "LOG_CONFIG_TYPES_NAME"
var DESCRIPTION = "LOG_CONFIG_TYPES_DESCRIPTION"
static var instance = null
static func jget_instance():
    jclinit_LogConfigTypesData()
    return instance
static func jset_instance(value):
    jclinit_LogConfigTypesData()
    instance = value
    return value

static var jclinitstate_LogConfigTypesData = false
static func jclinit_LogConfigTypesData():
    if jclinitstate_LogConfigTypesData:
        return
    jclinitstate_LogConfigTypesData = true
    instance = LogConfigTypesData.new().jinit_LogConfigTypesData_0()

func jfields_LogConfigTypesData():
    return self

func jinit_LogConfigTypesData_0():
    jclinit_LogConfigTypesData()
    super.jinit_JObject_0()
    self.jfields_LogConfigTypesData()
    return self

static func getInstance_0():
    jclinit_LogConfigTypesData()
    return LogConfigTypesData.instance

