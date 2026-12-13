# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.data
class_name TransformInfoDataData
extends JObject

const jinterfaces_TransformInfoDataData = " "
const jclassname_TransformInfoDataData = "org.allbinary.logic.visual.transform.info.data.TransformInfoDataData"
var UNCRYPTED_EXTENSION = null
var ENCRYPTED_EXTENSION = null
static var instance = null
static func jget_instance():
    jclinit_TransformInfoDataData()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoDataData()
    instance = value
    return value

static var jclinitstate_TransformInfoDataData = false
static func jclinit_TransformInfoDataData():
    if jclinitstate_TransformInfoDataData:
        return
    jclinitstate_TransformInfoDataData = true
    instance = TransformInfoDataData.new().jinit_TransformInfoDataData_0()

func jfields_TransformInfoDataData():
    self.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION
    self.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION
    return self

static func getInstance_0():
    jclinit_TransformInfoDataData()
    return TransformInfoDataData.instance

func jinit_TransformInfoDataData_0():
    jclinit_TransformInfoDataData()
    super.jinit_JObject_0()
    self.jfields_TransformInfoDataData()
    pass
    return self

