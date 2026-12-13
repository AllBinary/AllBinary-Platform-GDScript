# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoData
extends JObject

const jinterfaces_TransformInfoData = " "
const jclassname_TransformInfoData = "org.allbinary.logic.visual.transform.info.TransformInfoData"
var PARENT = "TRANSFORM_INFO_PARENT"
var MAPPED = "TRANSFORM_INFO_MAPPED"
var NAME = "TRANSFORM_INFO_NAME"
var DESCRIPTION = "TRANSFORM_INFO_DESCRIPTION"
var CATEGORY = "TRANSFORM_INFO_CATEGORY"
var OBJECTFILENAME = "TRANSFORM_INFO_OBJECTFILENAME"
var OBJECT = "TRANSFORM_INFO_OBJECT"
var OBJECTCONFIGFILENAME = "TRANSFORM_INFO_OBJECTCONFIGFILENAME"
var OBJECTCONFIG = "TRANSFORM_INFO_OBJECTCONFIG"
var TEMPLATEFILENAME = "TRANSFORM_INFO_TEMPLATEFILENAME"
var TEMPLATE = "TRANSFORM_INFO_TEMPLATE"
var DATAFILENAME = "TRANSFORM_INFO_DATAFILENAME"
var DATA = "TRANSFORM_INFO_DATA"
var LABEL = "TRANSFORM_INFO_LABEL"
var OWNER = null
var PARTIAL = null
static var instance = null
static func jget_instance():
    jclinit_TransformInfoData()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoData()
    instance = value
    return value

static var jclinitstate_TransformInfoData = false
static func jclinit_TransformInfoData():
    if jclinitstate_TransformInfoData:
        return
    jclinitstate_TransformInfoData = true
    instance = TransformInfoData.new().jinit_TransformInfoData_0()

func jfields_TransformInfoData():
    self.OWNER = (J.jstrs("OWNER_") + J.jstrs(self.NAME))
    self.PARTIAL = (J.jstrs("PARTIAL_") + J.jstrs(self.NAME))
    return self

static func getInstance_0():
    jclinit_TransformInfoData()
    return TransformInfoData.instance

func jinit_TransformInfoData_0():
    jclinit_TransformInfoData()
    super.jinit_JObject_0()
    self.jfields_TransformInfoData()
    pass
    return self

