# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
class_name StoreThemeCategory
extends Category

const jinterfaces_StoreThemeCategory = " StoreThemeCategoryInterface "
const jclassname_StoreThemeCategory = "org.allbinary.business.category.store.theme.StoreThemeCategory"
var transformInfoInterface = null
var themeVector = null

func jfields_StoreThemeCategory():
    return self

func jinit_StoreThemeCategory_3(transformInfoInterface, categoryPropertiesFactoryInterface, level):
    super.jinit_Category_2(categoryPropertiesFactoryInterface, level)
    self.jfields_StoreThemeCategory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformInfoInterface = transformInfoInterface
    self.themeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StoreThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface(transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface):
    super.jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
    self.jfields_StoreThemeCategory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformInfoInterface = transformInfoInterface
    self.themeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StoreThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int(transformInfoInterface, node, categoryPropertiesFactoryInterface, level):
    super.jinit_Category_2(categoryPropertiesFactoryInterface, level)
    self.jfields_StoreThemeCategory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformInfoInterface = transformInfoInterface
    self.themeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addThemes_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StoreThemeCategory_5(transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface):
    super.jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
    self.jfields_StoreThemeCategory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformInfoInterface = transformInfoInterface
    self.themeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addThemes_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTransformInfoInterface_0():
    return self.transformInfoInterface

func addThemes_1(node):
    var themesNode = DomSearchHelper.getNode_2(ThemesData.getInstance_0().NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var nodeList = themesNode.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var themeNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (J.d_compareTo_1(themeNode.getNodeName_0(), ThemeData.getInstance_0().NAME) == 0):
                self.themeVector.add_1(ThemeValidation.new().jinit_ThemeValidation_2(self, themeNode))
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addTheme_1(themeValidation):
    self.themeVector.add_1(themeValidation)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getThemes_0():
    return self.themeVector

func isValid_0():
    if (not J.d_booleanValue_0(super.isValid_0())):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func toHashMap_0():
    var categoryHashMap = super.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    categoryHashMap.put_2(ThemesData.getInstance_0().NAME, self.themeVector)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryHashMap

func toVector_0():
    var categoryVector = super.toVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return categoryVector

