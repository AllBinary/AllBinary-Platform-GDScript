# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoProperties
extends JObject

const jinterfaces_TransformInfoProperties = " "
const jclassname_TransformInfoProperties = "org.allbinary.logic.visual.transform.info.TransformInfoProperties"
var name = null
var label = null
var description = null
var objectFileName = null
var objectConfigFileName = null
var templateFileName = null

func jfields_TransformInfoProperties():
    return self

func jinit_TransformInfoProperties_6(name, label, description, objectFileName, objectConfigFileName, templateFileName):
    super.jinit_JObject_0()
    self.jfields_TransformInfoProperties()
    self.name = name
    self.label = label
    self.description = description
    self.objectFileName = objectFileName
    self.templateFileName = templateFileName
    self.objectConfigFileName = objectConfigFileName
    return self

func setName_1(value):
    self.name = value

func setDescription_1(value):
    self.description = value

func setViewFile_1(value):
    self.objectFileName = value

func setTemplateFile_1(value):
    self.templateFileName = value

func setObjectConfigFile_1(value):
    self.objectConfigFileName = value

func getName_0():
    return self.name

func getLabel_0():
    return self.label

func getDescription_0():
    return self.description

func getViewFile_0():
    return self.objectFileName

func getTemplateFile_0():
    return self.templateFileName

func getObjectConfigFile_0():
    return self.objectConfigFileName

