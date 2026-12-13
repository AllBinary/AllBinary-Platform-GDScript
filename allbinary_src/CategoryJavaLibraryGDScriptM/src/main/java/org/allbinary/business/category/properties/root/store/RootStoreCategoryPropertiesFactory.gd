# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store
class_name RootStoreCategoryPropertiesFactory
extends JObject

const jinterfaces_RootStoreCategoryPropertiesFactory = " CategoryPropertiesFactoryInterface "
const jclassname_RootStoreCategoryPropertiesFactory = "org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory"
var logUtil = null
var categoryPropertiesInterface = null

func jfields_RootStoreCategoryPropertiesFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_RootStoreCategoryPropertiesFactory_1(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_RootStoreCategoryPropertiesFactory()
    self.categoryPropertiesInterface = RootStoreCategoryProperties.new().jinit_RootStoreCategoryProperties_1(transformInfoInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(transformInfoInterface, abPath):
    super.jinit_JObject_0()
    self.jfields_RootStoreCategoryPropertiesFactory()
    self.categoryPropertiesInterface = RootStoreCategoryProperties.new().jinit_RootStoreCategoryProperties_2(transformInfoInterface, abPath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node(transformInfoInterface, node):
    super.jinit_JObject_0()
    self.jfields_RootStoreCategoryPropertiesFactory()
    self.categoryPropertiesInterface = RootStoreCategoryProperties.new().jinit_RootStoreCategoryProperties_2(transformInfoInterface, node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap(transformInfoInterface, categoryPropertiesHashMap):
    super.jinit_JObject_0()
    self.jfields_RootStoreCategoryPropertiesFactory()
    self.categoryPropertiesInterface = RootStoreCategoryProperties.new().jinit_RootStoreCategoryProperties_2(transformInfoInterface, categoryPropertiesHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_0():
    while true:
        return self.categoryPropertiesInterface
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

