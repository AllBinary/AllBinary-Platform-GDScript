# Generated Code Do Not Modify
# package org.allbinary.business.time
class_name TimeData
extends JObject

const jinterfaces_TimeData = " "
const jclassname_TimeData = "org.allbinary.business.time.TimeData"
var NAME = "TIME_NAME"
var START = "TIME_START"
var END = "TIME_END"
static var instance = null
static func jget_instance():
    jclinit_TimeData()
    return instance
static func jset_instance(value):
    jclinit_TimeData()
    instance = value
    return value

static var jclinitstate_TimeData = false
static func jclinit_TimeData():
    if jclinitstate_TimeData:
        return
    jclinitstate_TimeData = true
    instance = TimeData.new().jinit_TimeData_0()

func jfields_TimeData():
    return self

static func getInstance_0():
    jclinit_TimeData()
    return TimeData.instance

func jinit_TimeData_0():
    jclinit_TimeData()
    super.jinit_JObject_0()
    self.jfields_TimeData()
    pass
    return self

