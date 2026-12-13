# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
class_name StoreThemeCategoryPathView
extends CategoryView

const jinterfaces_StoreThemeCategoryPathView = " DomNodeInterface "
const jclassname_StoreThemeCategoryPathView = "org.allbinary.business.category.store.theme.StoreThemeCategoryPathView"

func jfields_StoreThemeCategoryPathView():
    return self

func jinit_StoreThemeCategoryPathView_1(categoryInterface):
    super.jinit_CategoryView_1(categoryInterface)
    self.jfields_StoreThemeCategoryPathView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    var node = super.toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeThemeCategoryInterface = getCategoryInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var themeArray = storeThemeCategoryInterface.getThemes_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(themeArray)
    if true:
        var i = 0
        while (i < size):
            var themeValidation = themeArray[i]
            var domNodeInterface = ThemePropertiesView.new().jinit_ThemePropertiesView_1(themeValidation)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(domNodeInterface.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

