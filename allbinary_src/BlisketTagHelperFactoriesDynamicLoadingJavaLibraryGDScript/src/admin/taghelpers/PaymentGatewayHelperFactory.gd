# Generated Code Do Not Modify
# package admin.taghelpers
class_name PaymentGatewayHelperFactory
extends JObject

const jinterfaces_PaymentGatewayHelperFactory = " TagHelperFactoryInterface "
const jclassname_PaymentGatewayHelperFactory = "admin.taghelpers.PaymentGatewayHelperFactory"
static var CLASSNAME = "admin.taghelpers.PaymentGatewayHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "PaymentGatewayFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_PaymentGatewayHelperFactory():
    return self

func jinit_PaymentGatewayHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_PaymentGatewayHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(PaymentGatewayHelperFactory.FACTORYNAME, PaymentGatewayHelperFactory.CLASSNAME, hashMap, pageContext)

