# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
class_name CssPropertyData
extends JObject

const jinterfaces_CssPropertyData = " "
const jclassname_CssPropertyData = "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData"
var NAME = "CSS_PROPERTY_NAME"
var VALUES = "CSS_PROPERTY_VALUES"
static var instance = null
static func jget_instance():
    jclinit_CssPropertyData()
    return instance
static func jset_instance(value):
    jclinit_CssPropertyData()
    instance = value
    return value

static var jclinitstate_CssPropertyData = false
static func jclinit_CssPropertyData():
    if jclinitstate_CssPropertyData:
        return
    jclinitstate_CssPropertyData = true
    instance = CssPropertyData.new().jinit_CssPropertyData_0()

func jfields_CssPropertyData():
    return self

static func getInstance_0():
    jclinit_CssPropertyData()
    return CssPropertyData.instance

func jinit_CssPropertyData_0():
    jclinit_CssPropertyData()
    super.jinit_JObject_0()
    self.jfields_CssPropertyData()
    pass
    return self

