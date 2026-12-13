# Generated Code Do Not Modify
# package admin.taghelpers
class_name PaymentTransactionHelperFactory
extends JObject

const jinterfaces_PaymentTransactionHelperFactory = " TagHelperFactoryInterface "
const jclassname_PaymentTransactionHelperFactory = "admin.taghelpers.PaymentTransactionHelperFactory"
static var CLASSNAME = "admin.taghelpers.PaymentTransactionHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "PaymentTransactionFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_PaymentTransactionHelperFactory():
    return self

func jinit_PaymentTransactionHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_PaymentTransactionHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(PaymentTransactionHelperFactory.FACTORYNAME, PaymentTransactionHelperFactory.CLASSNAME, hashMap, pageContext)

