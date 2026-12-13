# Generated Code Do Not Modify
# package org.allbinary.business.category
class_name CategoryAbstractFactory
extends JObject

const jinterfaces_CategoryAbstractFactory = " CategoryFactoryInterface "
const jclassname_CategoryAbstractFactory = "org.allbinary.business.category.CategoryAbstractFactory"
var logUtil = null
var commonStrings = null

func jfields_CategoryAbstractFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_CategoryAbstractFactory_0():
    super.jinit_JObject_0()
    self.jfields_CategoryAbstractFactory()
    pass
    return self

func getRootInstance_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getRootInstance_1(categoryAbPath):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getRootInstanceFromNode_1(node):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getInstance_1_String(categoryName):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
            self.logUtil.putF_3(self.commonStrings.START, self, "getInstance(String)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(categoryName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68345 = Category.new().jinit_Category_1(categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68345
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(String, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_3_CategoryInterface_CategoryInterface_String(rootCategoryInterface, parentCategoryInterface, categoryName):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
            self.logUtil.putF_3(self.commonStrings.START, self, "getInstance(CategoryInterface, CategoryInterface, String)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(categoryName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68785 = Category.new().jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68785
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(CategoryInterface, CategoryInterface , String, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_1_Node(node):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
            self.logUtil.putF_3(self.commonStrings.START, self, "getInstance(Node)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69275 = Category.new().jinit_Category_1(categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69275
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
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
            self.logUtil.putF_3(self.commonStrings.START, self, "getInstance(CategoryInterface, CategoryInterface, Node)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69711 = Category.new().jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69711
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_3_CategoryInterface_CategoryInterface_HashMap(rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
            self.logUtil.putF_3(self.commonStrings.START, self, "getInstance(CategoryInterface, CategoryInterface, HashMap)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new().jinit_CategoryPropertiesFactory_1(categoryPropertiesHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70198 = Category.new().jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70198
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

