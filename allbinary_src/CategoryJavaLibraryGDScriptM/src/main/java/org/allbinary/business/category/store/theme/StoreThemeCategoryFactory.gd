# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
class_name StoreThemeCategoryFactory
extends JObject

const jinterfaces_StoreThemeCategoryFactory = " CategoryFactoryInterface "
const jclassname_StoreThemeCategoryFactory = "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory"
var logUtil = null
var commonStrings = null
var transformInfoInterface = null

func jfields_StoreThemeCategoryFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_StoreThemeCategoryFactory_1(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_StoreThemeCategoryFactory()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3(self.commonStrings.START, self, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformInfoInterface = transformInfoInterface
    return self

func getRootInstance_0():
    while true:
        var categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.new().jinit_RootStoreThemeCategoryPropertiesFactory_1(self.transformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68472 = StoreThemeCategory.new().jinit_StoreThemeCategory_3(self.transformInfoInterface, categoryPropertiesFactoryInterface, 0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68472
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getRootInstance()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRootInstance_1(categoryAbPath):
    while true:
        var level = CategoryUtil.getPathLevel_1(categoryAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.new().jinit_RootStoreThemeCategoryPropertiesFactory_2(self.transformInfoInterface, categoryAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68854 = StoreThemeCategory.new().jinit_StoreThemeCategory_3(self.transformInfoInterface, categoryPropertiesFactoryInterface, level)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68854
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getRootInstance(String)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRootInstanceFromNode_1(node):
    while true:
        var categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.new().jinit_RootStoreThemeCategoryPropertiesFactory_2(self.transformInfoInterface, node)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPath = AbPath.new().jinit_AbPath_2(CategoryUtil.getNameFromNode_1(node), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var level = CategoryUtil.getPathLevel_1(categoryPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69353 = StoreThemeCategory.new().jinit_StoreThemeCategory_4(self.transformInfoInterface, node, categoryPropertiesFactoryInterface, level)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69353
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getRootInstance(node)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_2_String_int(categoryPath, level):
    while true:
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(categoryPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69702 = StoreThemeCategory.new().jinit_StoreThemeCategory_3(self.transformInfoInterface, categoryPropertiesFactoryInterface, level)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69702
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(String, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_3_CategoryInterface_CategoryInterface_String(rootCategoryInterface, parentCategoryInterface, categoryPath):
    while true:
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(categoryPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70060 = StoreThemeCategory.new().jinit_StoreThemeCategory_4(self.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70060
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(CategoryInterface, CategoryInterface , String, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_2_Node_int(node, level):
    while true:
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70444 = StoreThemeCategory.new().jinit_StoreThemeCategory_3(self.transformInfoInterface, categoryPropertiesFactoryInterface, level)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70444
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(Node, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_3_CategoryInterface_CategoryInterface_Node(rootCategoryInterface, parentCategoryInterface, node):
    while true:
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70798 = StoreThemeCategory.new().jinit_StoreThemeCategory_4(self.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70798
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_2_HashMap_int(categoryPropertiesHashMap, level):
    while true:
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(categoryPropertiesHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN71178 = StoreThemeCategory.new().jinit_StoreThemeCategory_3(self.transformInfoInterface, categoryPropertiesFactoryInterface, level)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN71178
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(HashMap)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_3_CategoryInterface_CategoryInterface_HashMap(rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap):
    while true:
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(categoryPropertiesHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN71536 = StoreThemeCategory.new().jinit_StoreThemeCategory_4(self.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN71536
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

