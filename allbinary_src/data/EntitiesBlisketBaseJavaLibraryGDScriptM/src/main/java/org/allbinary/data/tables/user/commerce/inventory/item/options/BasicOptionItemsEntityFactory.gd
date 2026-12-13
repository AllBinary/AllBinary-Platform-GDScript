# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.options
class_name BasicOptionItemsEntityFactory
extends JObject

const jinterfaces_BasicOptionItemsEntityFactory = " "
const jclassname_BasicOptionItemsEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_BasicOptionItemsEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_BasicOptionItemsEntityFactory()
    instance = value
    return value

static var jclinitstate_BasicOptionItemsEntityFactory = false
static func jclinit_BasicOptionItemsEntityFactory():
    if jclinitstate_BasicOptionItemsEntityFactory:
        return
    jclinitstate_BasicOptionItemsEntityFactory = true
    instance = BasicOptionItemsEntityFactory.new().jinit_BasicOptionItemsEntityFactory_0()

func jfields_BasicOptionItemsEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_BasicOptionItemsEntityFactory()
    return BasicOptionItemsEntityFactory.instance

func jinit_BasicOptionItemsEntityFactory_0():
    jclinit_BasicOptionItemsEntityFactory()
    super.jinit_JObject_0()
    self.jfields_BasicOptionItemsEntityFactory()
    pass
    return self

func getBasicOptionItemsEntityInstance_0():
    while true:
        var jreturnN67587 = BasicOptionItemsEntity.new().jinit_BasicOptionItemsEntity_0()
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

