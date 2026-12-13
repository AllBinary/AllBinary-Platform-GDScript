# Generated Code Do Not Modify
# package admin.taghelpers
class_name OrderHelperFactory
extends JObject

const jinterfaces_OrderHelperFactory = " TagHelperFactoryInterface "
const jclassname_OrderHelperFactory = "admin.taghelpers.OrderHelperFactory"
static var CLASSNAME = "admin.taghelpers.OrderHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "OrderHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_OrderHelperFactory():
    return self

func jinit_OrderHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_OrderHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(OrderHelperFactory.FACTORYNAME, OrderHelperFactory.CLASSNAME, hashMap, pageContext)

