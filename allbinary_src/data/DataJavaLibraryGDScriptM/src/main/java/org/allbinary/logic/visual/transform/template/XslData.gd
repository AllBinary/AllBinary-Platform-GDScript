# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template
class_name XslData
extends JObject

const jinterfaces_XslData = " "
const jclassname_XslData = "org.allbinary.logic.visual.transform.template.XslData"
var NAME = "XSL_NAME"
var ROOT_IMPORT_URI = "ROOT_IMPORT_URI"
static var instance = null
static func jget_instance():
    jclinit_XslData()
    return instance
static func jset_instance(value):
    jclinit_XslData()
    instance = value
    return value

static var jclinitstate_XslData = false
static func jclinit_XslData():
    if jclinitstate_XslData:
        return
    jclinitstate_XslData = true
    instance = XslData.new().jinit_XslData_0()

func jfields_XslData():
    return self

static func getInstance_0():
    jclinit_XslData()
    return XslData.instance

func jinit_XslData_0():
    jclinit_XslData()
    super.jinit_JObject_0()
    self.jfields_XslData()
    pass
    return self

