# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
class_name LogConfigsData
extends JObject

const jinterfaces_LogConfigsData = " "
const jclassname_LogConfigsData = "org.allbinary.logic.communication.log.config.LogConfigsData"
var NAME = "LOG_CONFIGS_NAME"
static var instance = null
static func jget_instance():
    jclinit_LogConfigsData()
    return instance
static func jset_instance(value):
    jclinit_LogConfigsData()
    instance = value
    return value

static var jclinitstate_LogConfigsData = false
static func jclinit_LogConfigsData():
    if jclinitstate_LogConfigsData:
        return
    jclinitstate_LogConfigsData = true
    instance = LogConfigsData.new().jinit_LogConfigsData_0()

func jfields_LogConfigsData():
    return self

func jinit_LogConfigsData_0():
    jclinit_LogConfigsData()
    super.jinit_JObject_0()
    self.jfields_LogConfigsData()
    return self

static func getInstance_0():
    jclinit_LogConfigsData()
    return LogConfigsData.instance

