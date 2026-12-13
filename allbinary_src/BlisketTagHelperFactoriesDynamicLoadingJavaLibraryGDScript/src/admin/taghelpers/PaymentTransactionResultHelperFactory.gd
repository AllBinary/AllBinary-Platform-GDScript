# Generated Code Do Not Modify
# package admin.taghelpers
class_name PaymentTransactionResultHelperFactory
extends JObject

const jinterfaces_PaymentTransactionResultHelperFactory = " TagHelperFactoryInterface "
const jclassname_PaymentTransactionResultHelperFactory = "admin.taghelpers.PaymentTransactionResultHelperFactory"
static var CLASSNAME = "admin.taghelpers.PaymentTransactionResultHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "PaymentTransactionResultFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_PaymentTransactionResultHelperFactory():
    return self

func jinit_PaymentTransactionResultHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_PaymentTransactionResultHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(PaymentTransactionResultHelperFactory.FACTORYNAME, PaymentTransactionResultHelperFactory.CLASSNAME, hashMap, pageContext)

