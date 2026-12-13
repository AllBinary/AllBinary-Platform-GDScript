# Generated Code Do Not Modify
# package org.allbinary.data.tables.category
class_name CategoryEntityFactory
extends JObject

const jinterfaces_CategoryEntityFactory = " "
const jclassname_CategoryEntityFactory = "org.allbinary.data.tables.category.CategoryEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_CategoryEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_CategoryEntityFactory()
    instance = value
    return value

static var jclinitstate_CategoryEntityFactory = false
static func jclinit_CategoryEntityFactory():
    if jclinitstate_CategoryEntityFactory:
        return
    jclinitstate_CategoryEntityFactory = true
    instance = CategoryEntityFactory.new().jinit_CategoryEntityFactory_0()

func jfields_CategoryEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_CategoryEntityFactory()
    return CategoryEntityFactory.instance

func jinit_CategoryEntityFactory_0():
    jclinit_CategoryEntityFactory()
    super.jinit_JObject_0()
    self.jfields_CategoryEntityFactory()
    pass
    return self

func getCategoryEntityInstance_0():
    while true:
        var jreturnN67567 = CategoryEntity.new().jinit_CategoryEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67567
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getCategoryEntityInstance()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

