# Generated Code Do Not Modify
# package org.allbinary.business.category
class_name CategoriesView
extends JObject

const jinterfaces_CategoriesView = " DomNodeInterface "
const jclassname_CategoriesView = "org.allbinary.business.category.CategoriesView"
var categoryInterface = null

func jfields_CategoriesView():
    return self

func jinit_CategoriesView_1(categoryInterface):
    super.jinit_JObject_0()
    self.jfields_CategoriesView()
    self.categoryInterface = categoryInterface
    return self

func toXmlNode_1(document):
    var node = CategoryView.new().jinit_CategoryView_1(self.categoryInterface).toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var childArray = self.categoryInterface.getChildNodes_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(childArray)
    if true:
        var i = 0
        while (i < size):
            var childCategoryInterface = childArray[i]
            var childCategoryNode = CategoriesView.new().jinit_CategoriesView_1(childCategoryInterface).toXmlNode_1(document)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(childCategoryNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

