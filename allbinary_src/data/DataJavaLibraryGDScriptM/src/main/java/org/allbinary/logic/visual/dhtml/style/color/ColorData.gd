# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.color
class_name ColorData
extends JObject

const jinterfaces_ColorData = " "
const jclassname_ColorData = "org.allbinary.logic.visual.dhtml.style.color.ColorData"
var NAME = "COLOR_NAME"
static var instance = null
static func jget_instance():
    jclinit_ColorData()
    return instance
static func jset_instance(value):
    jclinit_ColorData()
    instance = value
    return value

static var jclinitstate_ColorData = false
static func jclinit_ColorData():
    if jclinitstate_ColorData:
        return
    jclinitstate_ColorData = true
    instance = ColorData.new().jinit_ColorData_0()

func jfields_ColorData():
    return self

static func getInstance_0():
    jclinit_ColorData()
    return ColorData.instance

func jinit_ColorData_0():
    jclinit_ColorData()
    super.jinit_JObject_0()
    self.jfields_ColorData()
    pass
    return self

