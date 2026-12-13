# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.groups
class_name BasicGroupItemsEntityFactory
extends JObject

const jinterfaces_BasicGroupItemsEntityFactory = " "
const jclassname_BasicGroupItemsEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_BasicGroupItemsEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_BasicGroupItemsEntityFactory()
    instance = value
    return value

static var jclinitstate_BasicGroupItemsEntityFactory = false
static func jclinit_BasicGroupItemsEntityFactory():
    if jclinitstate_BasicGroupItemsEntityFactory:
        return
    jclinitstate_BasicGroupItemsEntityFactory = true
    instance = BasicGroupItemsEntityFactory.new().jinit_BasicGroupItemsEntityFactory_0()

func jfields_BasicGroupItemsEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_BasicGroupItemsEntityFactory()
    return BasicGroupItemsEntityFactory.instance

func jinit_BasicGroupItemsEntityFactory_0():
    jclinit_BasicGroupItemsEntityFactory()
    super.jinit_JObject_0()
    self.jfields_BasicGroupItemsEntityFactory()
    pass
    return self

func getBasicGroupItemsEntityInstance_0():
    while true:
        var jreturnN67587 = BasicGroupItemsEntity.new().jinit_BasicGroupItemsEntity_0()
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

