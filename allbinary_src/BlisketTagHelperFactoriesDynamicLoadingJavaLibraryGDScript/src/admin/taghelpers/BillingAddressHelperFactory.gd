# Generated Code Do Not Modify
# package admin.taghelpers
class_name BillingAddressHelperFactory
extends JObject

const jinterfaces_BillingAddressHelperFactory = " TagHelperFactoryInterface "
const jclassname_BillingAddressHelperFactory = "admin.taghelpers.BillingAddressHelperFactory"
static var CLASSNAME = "admin.taghelpers.BillingAddressHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "BillingAddressHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_BillingAddressHelperFactory():
    return self

func jinit_BillingAddressHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_BillingAddressHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(BillingAddressHelperFactory.FACTORYNAME, BillingAddressHelperFactory.CLASSNAME, hashMap, pageContext)

