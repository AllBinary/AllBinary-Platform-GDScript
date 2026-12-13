# Generated Code Do Not Modify
# package org.allbinary.business.category.store
class_name StoreCategoryFactory
extends CategoryAbstractFactory

const jinterfaces_StoreCategoryFactory = " CategoryFactoryInterface "
const jclassname_StoreCategoryFactory = "org.allbinary.business.category.store.StoreCategoryFactory"
var logUtil = null
var transformInfoInterface = null

func jfields_StoreCategoryFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreCategoryFactory_1(transformInfoInterface):
    super.jinit_CategoryAbstractFactory_0()
    self.jfields_StoreCategoryFactory()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().CATEGORY):
        self.logUtil.putF_3(self.commonStrings.START, self, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformInfoInterface = transformInfoInterface
    return self

func getRootInstance_0():
    while true:
        var categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.new().jinit_RootStoreCategoryPropertiesFactory_1(self.transformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68124 = Category.new().jinit_Category_1(categoryPropertiesFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68124
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(String, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRootInstance_1(categoryPath):
    while true:
        var level = CategoryUtil.getPathLevel_1(categoryPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.new().jinit_RootStoreCategoryPropertiesFactory_2(self.transformInfoInterface, categoryPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68491 = Category.new().jinit_Category_2(categoryPropertiesFactoryInterface, level)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68491
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(String, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRootInstanceFromNode_1(node):
    while true:
        var categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.new().jinit_RootStoreCategoryPropertiesFactory_2(self.transformInfoInterface, node)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryPath = AbPath.new().jinit_AbPath_2(CategoryUtil.getNameFromNode_1(node), StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var level = CategoryUtil.getPathLevel_1(categoryPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68976 = Category.new().jinit_Category_2(categoryPropertiesFactoryInterface, level)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68976
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getInstance(String, int)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

