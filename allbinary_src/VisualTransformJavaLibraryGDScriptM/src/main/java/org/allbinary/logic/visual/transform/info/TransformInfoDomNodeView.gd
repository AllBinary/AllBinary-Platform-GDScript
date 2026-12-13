# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoDomNodeView
extends TransformInfoDomNode

const jinterfaces_TransformInfoDomNodeView = " DomNodeInterface "
const jclassname_TransformInfoDomNodeView = "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView"

func jfields_TransformInfoDomNodeView():
    return self

func jinit_TransformInfoDomNodeView_2_TransformInfoInterface_String(transformInfoInterface, mapping):
    super.jinit_TransformInfoDomNode_2(transformInfoInterface, mapping)
    self.jfields_TransformInfoDomNodeView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoDomNodeView_1_TransformInfoInterface(transformInfoInterface):
    super.jinit_TransformInfoDomNode_1(transformInfoInterface)
    self.jfields_TransformInfoDomNodeView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoDomNodeView_2_String_String(name, mappedName):
    super.jinit_TransformInfoDomNode_2(name, mappedName)
    self.jfields_TransformInfoDomNodeView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoDomNodeView_1_String(name):
    super.jinit_TransformInfoDomNode_2(name, null)
    self.jfields_TransformInfoDomNodeView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    var transformInfoData = TransformInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var subViewNode = document.createElement_1(transformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewNameAttr = document.createAttribute_1(transformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    viewNameAttr.setValue_1(getTransformInfoInterface_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var componentNodeAttributes = subViewNode.getAttributes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    componentNodeAttributes.setNamedItem_1(viewNameAttr)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (getMappedName_0() != null):
        var mappedNameAttr = document.createAttribute_1(transformInfoData.MAPPED)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        mappedNameAttr.setValue_1(getMappedName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        componentNodeAttributes.setNamedItem_1(mappedNameAttr)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return subViewNode

