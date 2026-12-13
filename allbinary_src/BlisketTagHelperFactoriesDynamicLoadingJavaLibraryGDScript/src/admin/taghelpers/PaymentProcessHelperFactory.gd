# Generated Code Do Not Modify
# package admin.taghelpers
class_name PaymentProcessHelperFactory
extends JObject

const jinterfaces_PaymentProcessHelperFactory = " TagHelperFactoryInterface "
const jclassname_PaymentProcessHelperFactory = "admin.taghelpers.PaymentProcessHelperFactory"
static var CLASSNAME = "admin.taghelpers.PaymentProcessHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "PaymentProcessFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_PaymentProcessHelperFactory():
    return self

func jinit_PaymentProcessHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_PaymentProcessHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(PaymentProcessHelperFactory.FACTORYNAME, PaymentProcessHelperFactory.CLASSNAME, hashMap, pageContext)

