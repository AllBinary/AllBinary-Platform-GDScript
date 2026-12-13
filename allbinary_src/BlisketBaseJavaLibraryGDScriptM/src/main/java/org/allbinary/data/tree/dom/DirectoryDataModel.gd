# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name DirectoryDataModel
extends JObject

const jinterfaces_DirectoryDataModel = " DomNodeInterface TransformInterface "
const jclassname_DirectoryDataModel = "org.allbinary.data.tree.dom.DirectoryDataModel"
var fileBasicArrayList = null
var transformDocumentInterface = null
var NO_TYPE = 0

func jfields_DirectoryDataModel():
    return self

func jinit_DirectoryDataModel_1(file):
    super.jinit_JObject_0()
    self.jfields_DirectoryDataModel()
    self.fileBasicArrayList = Directory.getInstance_0().search_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformDocumentInterface = TransformDocumentFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTypeId_0():
    return self.NO_TYPE

func getTransformInfoInterface_0():
    return J.jnil()

func setTransformDocumentInterface_1(transformDocumentInterface):
    self.transformDocumentInterface = transformDocumentInterface

func getTransformDocumentInterface_0():
    return self.transformDocumentInterface

func toXmlNode_1(document):
    var dirNode = document.createElement_1("dir")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.fileBasicArrayList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nextFile = null
    var fileNode = null
    if true:
        var index = 0
        while (index < size):
            nextFile = self.fileBasicArrayList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            fileNode = FileDomDataModel.new().jinit_FileDomDataModel_1(nextFile).toXmlNode_1(document)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            dirNode.appendChild_1(fileNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return dirNode

func toXmlDoc_0():
    return getTransformDocumentInterface_0().getDoc_0()

func view_0():
    var node = toXmlNode_1(getTransformDocumentInterface_0().getDoc_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return XmlDocumentHelper.toString_1(getTransformDocumentInterface_0().getDoc_0())

