# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.special
class_name SpecialItemsEntityFactory
extends JObject

const jinterfaces_SpecialItemsEntityFactory = " "
const jclassname_SpecialItemsEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.item.special.SpecialItemsEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_SpecialItemsEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_SpecialItemsEntityFactory()
    instance = value
    return value

static var jclinitstate_SpecialItemsEntityFactory = false
static func jclinit_SpecialItemsEntityFactory():
    if jclinitstate_SpecialItemsEntityFactory:
        return
    jclinitstate_SpecialItemsEntityFactory = true
    instance = SpecialItemsEntityFactory.new().jinit_SpecialItemsEntityFactory_0()

func jfields_SpecialItemsEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_SpecialItemsEntityFactory()
    return SpecialItemsEntityFactory.instance

func jinit_SpecialItemsEntityFactory_0():
    jclinit_SpecialItemsEntityFactory()
    super.jinit_JObject_0()
    self.jfields_SpecialItemsEntityFactory()
    pass
    return self

func getSpecialItemsEntityInstance_0():
    while true:
        var jreturnN67587 = SpecialItemsEntity.new().jinit_SpecialItemsEntity_0()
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

