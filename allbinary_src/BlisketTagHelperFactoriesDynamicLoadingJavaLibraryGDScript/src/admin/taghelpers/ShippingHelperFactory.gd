# Generated Code Do Not Modify
# package admin.taghelpers
class_name ShippingHelperFactory
extends JObject

const jinterfaces_ShippingHelperFactory = " TagHelperFactoryInterface "
const jclassname_ShippingHelperFactory = "admin.taghelpers.ShippingHelperFactory"
static var CLASSNAME = "admin.taghelpers.ShippingHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "ShippingHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_ShippingHelperFactory():
    return self

func jinit_ShippingHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_ShippingHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(ShippingHelperFactory.FACTORYNAME, ShippingHelperFactory.CLASSNAME, hashMap, pageContext)

