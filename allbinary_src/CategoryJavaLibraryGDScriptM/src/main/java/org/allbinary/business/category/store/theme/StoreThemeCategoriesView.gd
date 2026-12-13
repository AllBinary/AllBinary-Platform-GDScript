# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
class_name StoreThemeCategoriesView
extends JObject

const jinterfaces_StoreThemeCategoriesView = " DomNodeInterface "
const jclassname_StoreThemeCategoriesView = "org.allbinary.business.category.store.theme.StoreThemeCategoriesView"
var categoryInterface = null

func jfields_StoreThemeCategoriesView():
    return self

func jinit_StoreThemeCategoriesView_1(categoryInterface):
    super.jinit_JObject_0()
    self.jfields_StoreThemeCategoriesView()
    self.categoryInterface = categoryInterface
    return self

func toXmlNode_1(document):
    var node = StoreThemeCategoryView.new().jinit_StoreThemeCategoryView_1(self.categoryInterface).toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var childArray = self.categoryInterface.getChildNodes_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(childArray)
    if true:
        var i = 0
        while (i < size):
            var childCategoryInterface = childArray[i]
            var childCategoryNode = StoreThemeCategoriesView.new().jinit_StoreThemeCategoriesView_1(childCategoryInterface).toXmlNode_1(document)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(childCategoryNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

