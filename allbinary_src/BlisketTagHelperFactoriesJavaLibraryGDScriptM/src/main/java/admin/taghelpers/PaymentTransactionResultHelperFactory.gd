# Generated Code Do Not Modify
# package admin.taghelpers
class_name PaymentTransactionResultHelperFactory
extends TagHelperFactory

const jinterfaces_PaymentTransactionResultHelperFactory = " "
const jclassname_PaymentTransactionResultHelperFactory = "admin.taghelpers.PaymentTransactionResultHelperFactory"
var logUtil = null

func jfields_PaymentTransactionResultHelperFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentTransactionResultHelperFactory_0():
    super.jinit_TagHelperFactory_0()
    self.jfields_PaymentTransactionResultHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    while true:
        var jreturnN67232 = PaymentTransactionResultHelper.new().jinit_PaymentTransactionResultHelper_2(hashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67232
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

