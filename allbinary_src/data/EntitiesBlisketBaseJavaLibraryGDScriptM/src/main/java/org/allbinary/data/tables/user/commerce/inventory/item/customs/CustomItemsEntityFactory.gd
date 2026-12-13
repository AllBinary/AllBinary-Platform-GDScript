# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.customs
class_name CustomItemsEntityFactory
extends JObject

const jinterfaces_CustomItemsEntityFactory = " "
const jclassname_CustomItemsEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.item.customs.CustomItemsEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_CustomItemsEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_CustomItemsEntityFactory()
    instance = value
    return value

static var jclinitstate_CustomItemsEntityFactory = false
static func jclinit_CustomItemsEntityFactory():
    if jclinitstate_CustomItemsEntityFactory:
        return
    jclinitstate_CustomItemsEntityFactory = true
    instance = CustomItemsEntityFactory.new().jinit_CustomItemsEntityFactory_0()

func jfields_CustomItemsEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_CustomItemsEntityFactory()
    return CustomItemsEntityFactory.instance

func jinit_CustomItemsEntityFactory_0():
    jclinit_CustomItemsEntityFactory()
    super.jinit_JObject_0()
    self.jfields_CustomItemsEntityFactory()
    pass
    return self

func getCustomItemsEntityInstance_0():
    while true:
        var jreturnN67587 = CustomItemsEntity.new().jinit_CustomItemsEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67587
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

