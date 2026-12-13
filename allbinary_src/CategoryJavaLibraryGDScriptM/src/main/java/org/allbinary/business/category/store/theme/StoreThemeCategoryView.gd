# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
class_name StoreThemeCategoryView
extends CategoryView

const jinterfaces_StoreThemeCategoryView = " DomNodeInterface "
const jclassname_StoreThemeCategoryView = "org.allbinary.business.category.store.theme.StoreThemeCategoryView"

func jfields_StoreThemeCategoryView():
    return self

func jinit_StoreThemeCategoryView_1(categoryInterface):
    super.jinit_CategoryView_1(categoryInterface)
    self.jfields_StoreThemeCategoryView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    var node = super.toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeThemeCategoryInterface = getCategoryInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var themeValidationArray = storeThemeCategoryInterface.getThemes_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    Arrays.sort_2(themeValidationArray, ThemeComparator.new().jinit_ThemeComparator_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(themeValidationArray)
    if true:
        var index = 0
        while (index < size):
            var themeValidation = themeValidationArray[index]
            node.appendChild_1(themeValidation.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

