# Generated Code Do Not Modify
# package org.allbinary.business.forward
class_name ForwardData
extends JObject

const jinterfaces_ForwardData = " "
const jclassname_ForwardData = "org.allbinary.business.forward.ForwardData"
var PAGE = "FORWARD_PAGE"
var NAME = "FORWARD_NAME"
var VALUE = "FORWARD_VALUE"
static var instance = null
static func jget_instance():
    jclinit_ForwardData()
    return instance
static func jset_instance(value):
    jclinit_ForwardData()
    instance = value
    return value

static var jclinitstate_ForwardData = false
static func jclinit_ForwardData():
    if jclinitstate_ForwardData:
        return
    jclinitstate_ForwardData = true
    instance = ForwardData.new().jinit_ForwardData_0()

func jfields_ForwardData():
    return self

func jinit_ForwardData_0():
    jclinit_ForwardData()
    super.jinit_JObject_0()
    self.jfields_ForwardData()
    pass
    return self

static func getInstance_0():
    jclinit_ForwardData()
    return ForwardData.instance

