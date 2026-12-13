# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfosData
extends JObject

const jinterfaces_TransformInfosData = " "
const jclassname_TransformInfosData = "org.allbinary.logic.visual.transform.info.TransformInfosData"
var NAME = "TRANSFORM_INFOS_NAME"
var GROUP = "TRANSFORM_INFOS_GROUP"
var ALL = "TRANSFORM_INFOS_ALL"
var PREVIEW = "TRANSFORM_INFOS_PREVIEW"
var SMALL_PREVIEW = "TRANSFORM_INFOS_SMALL_PREVIEW"
static var instance = null
static func jget_instance():
    jclinit_TransformInfosData()
    return instance
static func jset_instance(value):
    jclinit_TransformInfosData()
    instance = value
    return value

static var jclinitstate_TransformInfosData = false
static func jclinit_TransformInfosData():
    if jclinitstate_TransformInfosData:
        return
    jclinitstate_TransformInfosData = true
    instance = TransformInfosData.new().jinit_TransformInfosData_0()

func jfields_TransformInfosData():
    return self

func jinit_TransformInfosData_0():
    jclinit_TransformInfosData()
    super.jinit_JObject_0()
    self.jfields_TransformInfosData()
    pass
    return self

static func getInstance_0():
    jclinit_TransformInfosData()
    return TransformInfosData.instance

