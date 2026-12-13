# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
class_name TransactionEntityFactory
extends JObject

const jinterfaces_TransactionEntityFactory = " "
const jclassname_TransactionEntityFactory = "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransactionEntityFactory()
    return instance
static func jset_instance(value):
    jclinit_TransactionEntityFactory()
    instance = value
    return value

static var jclinitstate_TransactionEntityFactory = false
static func jclinit_TransactionEntityFactory():
    if jclinitstate_TransactionEntityFactory:
        return
    jclinitstate_TransactionEntityFactory = true
    instance = TransactionEntityFactory.new().jinit_TransactionEntityFactory_0()

func jfields_TransactionEntityFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransactionEntityFactory()
    return TransactionEntityFactory.instance

func jinit_TransactionEntityFactory_0():
    jclinit_TransactionEntityFactory()
    super.jinit_JObject_0()
    self.jfields_TransactionEntityFactory()
    pass
    return self

func getTransactionEntityInstance_0():
    while true:
        var jreturnN67587 = TransactionEntity.new().jinit_TransactionEntity_0()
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

