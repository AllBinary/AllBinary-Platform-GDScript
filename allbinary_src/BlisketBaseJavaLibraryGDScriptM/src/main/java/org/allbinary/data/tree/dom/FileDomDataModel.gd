# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name FileDomDataModel
extends JObject

const jinterfaces_FileDomDataModel = " DomNodeInterface "
const jclassname_FileDomDataModel = "org.allbinary.data.tree.dom.FileDomDataModel"
var file = null

func jfields_FileDomDataModel():
    return self

func jinit_FileDomDataModel_1(file):
    super.jinit_JObject_0()
    self.jfields_FileDomDataModel()
    self.file = file
    return self

func toXmlNode_1(document):
    var tableMappingInterface = FileTableMapping.new().jinit_FileTableMapping_1(self.file)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = tableMappingInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ModDomHelper.createNodeWithValueNodes_3(document, "file", hashMap)

