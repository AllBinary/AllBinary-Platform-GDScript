# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
class_name ThemeData
extends JObject

const jinterfaces_ThemeData = " "
const jclassname_ThemeData = "org.allbinary.logic.visual.theme.ThemeData"
var NAME = "THEME_NAME"
var PATH = "THEME_PATH"
var PREVIEW_IMAGE_NAME = "THEME_PREVIEW_IMAGE_NAME"
var PREVIEW_IMAGE_PATH = "THEME_PREVIEW_IMAGE_PATH"
static var instance = null
static func jget_instance():
    jclinit_ThemeData()
    return instance
static func jset_instance(value):
    jclinit_ThemeData()
    instance = value
    return value

static var jclinitstate_ThemeData = false
static func jclinit_ThemeData():
    if jclinitstate_ThemeData:
        return
    jclinitstate_ThemeData = true
    instance = ThemeData.new().jinit_ThemeData_0()

func jfields_ThemeData():
    return self

static func getInstance_0():
    jclinit_ThemeData()
    return ThemeData.instance

func jinit_ThemeData_0():
    jclinit_ThemeData()
    super.jinit_JObject_0()
    self.jfields_ThemeData()
    pass
    return self

