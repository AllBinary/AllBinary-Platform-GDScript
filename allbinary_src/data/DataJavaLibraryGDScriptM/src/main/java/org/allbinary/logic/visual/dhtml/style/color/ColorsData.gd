# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.color
class_name ColorsData
extends JObject

const jinterfaces_ColorsData = " "
const jclassname_ColorsData = "org.allbinary.logic.visual.dhtml.style.color.ColorsData"
var NAME = "COLORS_NAME"
static var instance = null
static func jget_instance():
    jclinit_ColorsData()
    return instance
static func jset_instance(value):
    jclinit_ColorsData()
    instance = value
    return value

static var jclinitstate_ColorsData = false
static func jclinit_ColorsData():
    if jclinitstate_ColorsData:
        return
    jclinitstate_ColorsData = true
    instance = ColorsData.new().jinit_ColorsData_0()

func jfields_ColorsData():
    return self

static func getInstance_0():
    jclinit_ColorsData()
    return ColorsData.instance

func jinit_ColorsData_0():
    jclinit_ColorsData()
    super.jinit_JObject_0()
    self.jfields_ColorsData()
    pass
    return self

