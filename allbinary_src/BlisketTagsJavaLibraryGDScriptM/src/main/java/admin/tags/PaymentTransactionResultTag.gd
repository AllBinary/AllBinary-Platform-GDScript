# Generated Code Do Not Modify
# package admin.tags
class_name PaymentTransactionResultTag
extends TableTag

const jinterfaces_PaymentTransactionResultTag = " "
const jclassname_PaymentTransactionResultTag = "admin.tags.PaymentTransactionResultTag"

func jfields_PaymentTransactionResultTag():
    return self

func jinit_PaymentTransactionResultTag_0():
    super.jinit_TableTag_0()
    self.jfields_PaymentTransactionResultTag()
    setTagHelperFactory_1(PaymentTransactionResultHelperFactory.new().jinit_PaymentTransactionResultHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(PaymentTransactionResultHelperFactory.new().jinit_PaymentTransactionResultHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

