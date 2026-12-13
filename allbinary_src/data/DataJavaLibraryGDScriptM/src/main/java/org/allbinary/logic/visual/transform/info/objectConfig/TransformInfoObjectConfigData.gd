# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
class_name TransformInfoObjectConfigData
extends JObject

const jinterfaces_TransformInfoObjectConfigData = " "
const jclassname_TransformInfoObjectConfigData = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"
var NAME = "OBJECTCONFIG_NAME"
var VARKEY = "$"
var UNCRYPTED_EXTENSION = null
var ENCRYPTED_EXTENSION = null
static var instance = null
static func jget_instance():
    jclinit_TransformInfoObjectConfigData()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoObjectConfigData()
    instance = value
    return value

static var jclinitstate_TransformInfoObjectConfigData = false
static func jclinit_TransformInfoObjectConfigData():
    if jclinitstate_TransformInfoObjectConfigData:
        return
    jclinitstate_TransformInfoObjectConfigData = true
    instance = TransformInfoObjectConfigData.new().jinit_TransformInfoObjectConfigData_0()

func jfields_TransformInfoObjectConfigData():
    self.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION
    self.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION
    return self

static func getInstance_0():
    jclinit_TransformInfoObjectConfigData()
    return TransformInfoObjectConfigData.instance

func jinit_TransformInfoObjectConfigData_0():
    jclinit_TransformInfoObjectConfigData()
    super.jinit_JObject_0()
    self.jfields_TransformInfoObjectConfigData()
    pass
    return self

