# Generated Code Do Not Modify
# package admin.tags
class_name PaymentTransactionTag
extends TableTag

const jinterfaces_PaymentTransactionTag = " "
const jclassname_PaymentTransactionTag = "admin.tags.PaymentTransactionTag"

func jfields_PaymentTransactionTag():
    return self

func jinit_PaymentTransactionTag_0():
    super.jinit_TableTag_0()
    self.jfields_PaymentTransactionTag()
    setTagHelperFactory_1(PaymentTransactionHelperFactory.new().jinit_PaymentTransactionHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(PaymentTransactionHelperFactory.new().jinit_PaymentTransactionHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

