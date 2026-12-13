# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item
class_name InventoryEntityFactory
extends JObject

const jinterfaces_InventoryEntityFactory = " "
const jclassname_InventoryEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_InventoryEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_InventoryEntityFactory()
    instance = value
    return value

static var jclinitstate_InventoryEntityFactory = false
static func jclinit_InventoryEntityFactory():
    if jclinitstate_InventoryEntityFactory:
        return
    jclinitstate_InventoryEntityFactory = true
    instance = InventoryEntityFactory.new().jinit_InventoryEntityFactory_0()

func jfields_InventoryEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_InventoryEntityFactory()
    return InventoryEntityFactory.instance

func jinit_InventoryEntityFactory_0():
    jclinit_InventoryEntityFactory()
    super.jinit_JObject_0()
    self.jfields_InventoryEntityFactory()
    pass
    return self

func getInventoryEntityInstance_0():
    while true:
        var jreturnN67582 = InventoryEntity.new().jinit_InventoryEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67582
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getInventoryEntityInstance()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

