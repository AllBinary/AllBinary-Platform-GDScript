# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
class_name ThemesData
extends JObject

const jinterfaces_ThemesData = " "
const jclassname_ThemesData = "org.allbinary.logic.visual.theme.ThemesData"
var NAME = "THEMES_NAME"
static var instance = null
static func jget_instance():
    jclinit_ThemesData()
    return instance
static func jset_instance(value):
    jclinit_ThemesData()
    instance = value
    return value

static var jclinitstate_ThemesData = false
static func jclinit_ThemesData():
    if jclinitstate_ThemesData:
        return
    jclinitstate_ThemesData = true
    instance = ThemesData.new().jinit_ThemesData_0()

func jfields_ThemesData():
    return self

static func getInstance_0():
    jclinit_ThemesData()
    return ThemesData.instance

func jinit_ThemesData_0():
    jclinit_ThemesData()
    super.jinit_JObject_0()
    self.jfields_ThemesData()
    pass
    return self

