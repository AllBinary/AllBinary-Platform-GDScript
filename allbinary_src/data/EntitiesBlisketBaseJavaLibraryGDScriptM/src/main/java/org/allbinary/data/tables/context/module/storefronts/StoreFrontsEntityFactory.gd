# Generated Code Do Not Modify
# package org.allbinary.data.tables.context.module.storefronts
class_name StoreFrontsEntityFactory
extends JObject

const jinterfaces_StoreFrontsEntityFactory = " "
const jclassname_StoreFrontsEntityFactory = "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_StoreFrontsEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_StoreFrontsEntityFactory()
    instance = value
    return value

static var jclinitstate_StoreFrontsEntityFactory = false
static func jclinit_StoreFrontsEntityFactory():
    if jclinitstate_StoreFrontsEntityFactory:
        return
    jclinitstate_StoreFrontsEntityFactory = true
    instance = StoreFrontsEntityFactory.new().jinit_StoreFrontsEntityFactory_0()

func jfields_StoreFrontsEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_StoreFrontsEntityFactory()
    return StoreFrontsEntityFactory.instance

func jinit_StoreFrontsEntityFactory_0():
    jclinit_StoreFrontsEntityFactory()
    super.jinit_JObject_0()
    self.jfields_StoreFrontsEntityFactory()
    pass
    return self

func getStoreFrontsEntityInstance_0():
    while true:
        var jreturnN67577 = StoreFrontsEntity.new().jinit_StoreFrontsEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67577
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

