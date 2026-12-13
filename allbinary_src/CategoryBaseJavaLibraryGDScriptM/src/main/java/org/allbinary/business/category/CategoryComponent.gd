# Generated Code Do Not Modify
# package org.allbinary.business.category
class_name CategoryComponent
extends CategoryView

const jinterfaces_CategoryComponent = " TransformInterface "
const jclassname_CategoryComponent = "org.allbinary.business.category.CategoryComponent"
var NO_TYPE = 0

func jfields_CategoryComponent():
    return self

func jinit_CategoryComponent_1(categoryInterface):
    super.jinit_CategoryView_1(categoryInterface)
    self.jfields_CategoryComponent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTypeId_0():
    return self.NO_TYPE

func getTransformDocumentInterface_0():
    return J.jnil()

func getTransformInfoInterface_0():
    return J.jnil()

func setTransformDocumentInterface_1(viewDocumentInterface):
    pass

func toXmlDoc_0():
    var document = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    document.appendChild_1(CategoryView.new().jinit_CategoryView_1(getCategoryInterface_0()).toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return document

func view_0():
    return J.jnil()

