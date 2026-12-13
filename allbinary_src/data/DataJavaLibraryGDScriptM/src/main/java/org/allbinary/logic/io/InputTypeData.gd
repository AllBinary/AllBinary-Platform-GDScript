# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name InputTypeData
extends JObject

const jinterfaces_InputTypeData = " "
const jclassname_InputTypeData = "org.allbinary.logic.io.InputTypeData"
var NAME = "INPUT_TYPE_NAME"
static var instance = null
static func jget_instance():
    jclinit_InputTypeData()
    return instance
static func jset_instance(value):
    jclinit_InputTypeData()
    instance = value
    return value

static var jclinitstate_InputTypeData = false
static func jclinit_InputTypeData():
    if jclinitstate_InputTypeData:
        return
    jclinitstate_InputTypeData = true
    instance = InputTypeData.new().jinit_InputTypeData_0()

func jfields_InputTypeData():
    return self

static func getInstance_0():
    jclinit_InputTypeData()
    return InputTypeData.instance

func jinit_InputTypeData_0():
    jclinit_InputTypeData()
    super.jinit_JObject_0()
    self.jfields_InputTypeData()
    pass
    return self

