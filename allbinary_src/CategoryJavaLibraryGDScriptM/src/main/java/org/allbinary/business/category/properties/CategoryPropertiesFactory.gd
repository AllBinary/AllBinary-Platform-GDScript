# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
class_name CategoryPropertiesFactory
extends JObject

const jinterfaces_CategoryPropertiesFactory = " CategoryPropertiesFactoryInterface "
const jclassname_CategoryPropertiesFactory = "org.allbinary.business.category.properties.CategoryPropertiesFactory"
var logUtil = null
var categoryPropertiesInterface = null

func jfields_CategoryPropertiesFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CategoryPropertiesFactory_1_String(name):
    super.jinit_JObject_0()
    self.jfields_CategoryPropertiesFactory()
    self.categoryPropertiesInterface = CategoryProperties.new().jinit_CategoryProperties_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CategoryPropertiesFactory_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_CategoryPropertiesFactory()
    self.categoryPropertiesInterface = CategoryProperties.new().jinit_CategoryProperties_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CategoryPropertiesFactory_1_HashMap(categoryPropertiesHashMap):
    super.jinit_JObject_0()
    self.jfields_CategoryPropertiesFactory()
    self.categoryPropertiesInterface = CategoryProperties.new().jinit_CategoryProperties_1(categoryPropertiesHashMap)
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

