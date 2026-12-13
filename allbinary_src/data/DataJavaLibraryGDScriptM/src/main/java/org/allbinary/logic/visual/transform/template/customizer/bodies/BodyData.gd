# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies
class_name BodyData
extends JObject

const jinterfaces_BodyData = " "
const jclassname_BodyData = "org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData"
var NAME = "BODY_NAME"
var VIEWNAMEKEY = "Body"
var MIN = 0
static var instance = null
static func jget_instance():
    jclinit_BodyData()
    return instance
static func jset_instance(value):
    jclinit_BodyData()
    instance = value
    return value

static var jclinitstate_BodyData = false
static func jclinit_BodyData():
    if jclinitstate_BodyData:
        return
    jclinitstate_BodyData = true
    instance = BodyData.new().jinit_BodyData_0()

func jfields_BodyData():
    return self

func jinit_BodyData_0():
    jclinit_BodyData()
    super.jinit_JObject_0()
    self.jfields_BodyData()
    pass
    return self

static func getInstance_0():
    jclinit_BodyData()
    return BodyData.instance

