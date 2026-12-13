# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
class_name TransactionResultEntityFactory
extends JObject

const jinterfaces_TransactionResultEntityFactory = " "
const jclassname_TransactionResultEntityFactory = "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransactionResultEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_TransactionResultEntityFactory()
    instance = value
    return value

static var jclinitstate_TransactionResultEntityFactory = false
static func jclinit_TransactionResultEntityFactory():
    if jclinitstate_TransactionResultEntityFactory:
        return
    jclinitstate_TransactionResultEntityFactory = true
    instance = TransactionResultEntityFactory.new().jinit_TransactionResultEntityFactory_0()

func jfields_TransactionResultEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransactionResultEntityFactory()
    return TransactionResultEntityFactory.instance

func jinit_TransactionResultEntityFactory_0():
    jclinit_TransactionResultEntityFactory()
    super.jinit_JObject_0()
    self.jfields_TransactionResultEntityFactory()
    pass
    return self

func getTransactionResultEntityInstance_0():
    while true:
        var jreturnN67587 = TransactionResultEntity.new().jinit_TransactionResultEntity_0()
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

