# Generated Code Do Not Modify
# package admin.taghelpers
class_name PaymentHelperFactory
extends JObject

const jinterfaces_PaymentHelperFactory = " TagHelperFactoryInterface "
const jclassname_PaymentHelperFactory = "admin.taghelpers.PaymentHelperFactory"
static var CLASSNAME = "admin.taghelpers.PaymentHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "PaymentHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_PaymentHelperFactory():
    return self

func jinit_PaymentHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_PaymentHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(PaymentHelperFactory.FACTORYNAME, PaymentHelperFactory.CLASSNAME, hashMap, pageContext)

