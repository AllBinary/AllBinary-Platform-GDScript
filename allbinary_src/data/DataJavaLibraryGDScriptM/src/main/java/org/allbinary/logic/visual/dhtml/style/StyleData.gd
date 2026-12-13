# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style
class_name StyleData
extends JObject

const jinterfaces_StyleData = " "
const jclassname_StyleData = "org.allbinary.logic.visual.dhtml.style.StyleData"
var NAME = "STYLE_NAME"
var NAMEMAXLEN = 255
static var instance = null
static func jget_instance():
    jclinit_StyleData()
    return instance
static func jset_instance(value):
    jclinit_StyleData()
    instance = value
    return value

static var jclinitstate_StyleData = false
static func jclinit_StyleData():
    if jclinitstate_StyleData:
        return
    jclinitstate_StyleData = true
    instance = StyleData.new().jinit_StyleData_0()

func jfields_StyleData():
    return self

static func getInstance_0():
    jclinit_StyleData()
    return StyleData.instance

func jinit_StyleData_0():
    jclinit_StyleData()
    super.jinit_JObject_0()
    self.jfields_StyleData()
    pass
    return self

