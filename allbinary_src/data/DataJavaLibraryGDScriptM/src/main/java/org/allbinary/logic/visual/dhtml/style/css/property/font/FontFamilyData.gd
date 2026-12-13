# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property.font
class_name FontFamilyData
extends JObject

const jinterfaces_FontFamilyData = " "
const jclassname_FontFamilyData = "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyData"
var NAME = "FONT_FAMILY_NAME"
var VALUE = "font-family"
static var instance = null
static func jget_instance():
    jclinit_FontFamilyData()
    return instance
static func jset_instance(value):
    jclinit_FontFamilyData()
    instance = value
    return value

static var jclinitstate_FontFamilyData = false
static func jclinit_FontFamilyData():
    if jclinitstate_FontFamilyData:
        return
    jclinitstate_FontFamilyData = true
    instance = FontFamilyData.new().jinit_FontFamilyData_0()

func jfields_FontFamilyData():
    return self

static func getInstance_0():
    jclinit_FontFamilyData()
    return FontFamilyData.instance

func jinit_FontFamilyData_0():
    jclinit_FontFamilyData()
    super.jinit_JObject_0()
    self.jfields_FontFamilyData()
    pass
    return self

