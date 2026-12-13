# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
class_name LogoData
extends JObject

const jinterfaces_LogoData = " "
const jclassname_LogoData = "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData"
var NAME = "LOGO_NAME"
var IMAGEPATH = "LOGO_IMAGE_PATH"
var IMAGEFILENAME = "LOGO_IMAGE_FILE_NAME"
var IMAGE = "LOGO_IMAGE"
static var instance = null
static func jget_instance():
    jclinit_LogoData()
    return instance
static func jset_instance(value):
    jclinit_LogoData()
    instance = value
    return value

static var jclinitstate_LogoData = false
static func jclinit_LogoData():
    if jclinitstate_LogoData:
        return
    jclinitstate_LogoData = true
    instance = LogoData.new().jinit_LogoData_0()

func jfields_LogoData():
    return self

static func getInstance_0():
    jclinit_LogoData()
    return LogoData.instance

func jinit_LogoData_0():
    jclinit_LogoData()
    super.jinit_JObject_0()
    self.jfields_LogoData()
    pass
    return self

