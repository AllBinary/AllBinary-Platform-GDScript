# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name OutputTypeData
extends JObject

const jinterfaces_OutputTypeData = " "
const jclassname_OutputTypeData = "org.allbinary.logic.io.OutputTypeData"
var NAME = "OUTPUT_TYPE_NAME"
static var instance = null
static func jget_instance():
    jclinit_OutputTypeData()
    return instance
static func jset_instance(value):
    jclinit_OutputTypeData()
    instance = value
    return value

static var jclinitstate_OutputTypeData = false
static func jclinit_OutputTypeData():
    if jclinitstate_OutputTypeData:
        return
    jclinitstate_OutputTypeData = true
    instance = OutputTypeData.new().jinit_OutputTypeData_0()

func jfields_OutputTypeData():
    return self

func jinit_OutputTypeData_0():
    jclinit_OutputTypeData()
    super.jinit_JObject_0()
    self.jfields_OutputTypeData()
    pass
    return self

static func getInstance_0():
    jclinit_OutputTypeData()
    return OutputTypeData.instance

