# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title
class_name TitleData
extends JObject

const jinterfaces_TitleData = " "
const jclassname_TitleData = "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData"
var NAME = "TITLE_NAME"
var TEXT = "TITLE_TEXT"
var VIEWNAMEKEY = "Title"
var MAXLEN = 255
static var instance = null
static func jget_instance():
    jclinit_TitleData()
    return instance
static func jset_instance(value):
    jclinit_TitleData()
    instance = value
    return value

static var jclinitstate_TitleData = false
static func jclinit_TitleData():
    if jclinitstate_TitleData:
        return
    jclinitstate_TitleData = true
    instance = TitleData.new().jinit_TitleData_0()

func jfields_TitleData():
    return self

static func getInstance_0():
    jclinit_TitleData()
    return TitleData.instance

func jinit_TitleData_0():
    jclinit_TitleData()
    super.jinit_JObject_0()
    self.jfields_TitleData()
    pass
    return self

