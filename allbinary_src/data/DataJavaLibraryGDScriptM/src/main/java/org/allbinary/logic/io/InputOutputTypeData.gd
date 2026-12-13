# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name InputOutputTypeData
extends JObject

const jinterfaces_InputOutputTypeData = " "
const jclassname_InputOutputTypeData = "org.allbinary.logic.io.InputOutputTypeData"
var NAME = "INPUT_OUTPUT_TYPE_NAME"
var FILE = "INPUT_OUTPUT_TYPE_FILE"
var RESPONSE = "INPUT_OUTPUT_TYPE_RESPONSE"
var DB = "INPUT_OUTPUT_TYPE_DB"
var JSP = "jsp"
var JSP_FRAGMENT = "jspf"
var PHP = "php"
var ASP = "asp"
var PL = "pl"
var DEFAULT = null
var DEFAULT_FRAGMENT = null
static var instance = null
static func jget_instance():
    jclinit_InputOutputTypeData()
    return instance
static func jset_instance(value):
    jclinit_InputOutputTypeData()
    instance = value
    return value

static var jclinitstate_InputOutputTypeData = false
static func jclinit_InputOutputTypeData():
    if jclinitstate_InputOutputTypeData:
        return
    jclinitstate_InputOutputTypeData = true
    instance = InputOutputTypeData.new().jinit_InputOutputTypeData_0()

func jfields_InputOutputTypeData():
    self.DEFAULT = self.JSP
    self.DEFAULT_FRAGMENT = self.JSP_FRAGMENT
    return self

static func getInstance_0():
    jclinit_InputOutputTypeData()
    return InputOutputTypeData.instance

func jinit_InputOutputTypeData_0():
    jclinit_InputOutputTypeData()
    super.jinit_JObject_0()
    self.jfields_InputOutputTypeData()
    pass
    return self

