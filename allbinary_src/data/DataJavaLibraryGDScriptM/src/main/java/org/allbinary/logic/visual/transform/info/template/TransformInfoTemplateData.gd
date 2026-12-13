# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.template
class_name TransformInfoTemplateData
extends JObject

const jinterfaces_TransformInfoTemplateData = " "
const jclassname_TransformInfoTemplateData = "org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData"
var UNCRYPTED_EXTENSION = "xsl"
var ENCRYPTED_EXTENSION = "abv"
static var instance = null
static func jget_instance():
    jclinit_TransformInfoTemplateData()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoTemplateData()
    instance = value
    return value

static var jclinitstate_TransformInfoTemplateData = false
static func jclinit_TransformInfoTemplateData():
    if jclinitstate_TransformInfoTemplateData:
        return
    jclinitstate_TransformInfoTemplateData = true
    instance = TransformInfoTemplateData.new().jinit_TransformInfoTemplateData_0()

func jfields_TransformInfoTemplateData():
    return self

static func getInstance_0():
    jclinit_TransformInfoTemplateData()
    return TransformInfoTemplateData.instance

func jinit_TransformInfoTemplateData_0():
    jclinit_TransformInfoTemplateData()
    super.jinit_JObject_0()
    self.jfields_TransformInfoTemplateData()
    pass
    return self

