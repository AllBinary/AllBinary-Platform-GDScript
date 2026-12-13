# Generated Code Do Not Modify
# package admin.taghelpers
class_name ShippingAddressHelperFactory
extends JObject

const jinterfaces_ShippingAddressHelperFactory = " TagHelperFactoryInterface "
const jclassname_ShippingAddressHelperFactory = "admin.taghelpers.ShippingAddressHelperFactory"
static var CLASSNAME = "admin.taghelpers.ShippingAddressHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "ShippingAddressHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_ShippingAddressHelperFactory():
    return self

func jinit_ShippingAddressHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_ShippingAddressHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(ShippingAddressHelperFactory.FACTORYNAME, ShippingAddressHelperFactory.CLASSNAME, hashMap, pageContext)

