# Generated Code Do Not Modify
# package admin.taghelpers
class_name OrderItemsHelperFactory
extends JObject

const jinterfaces_OrderItemsHelperFactory = " TagHelperFactoryInterface "
const jclassname_OrderItemsHelperFactory = "admin.taghelpers.OrderItemsHelperFactory"
static var CLASSNAME = "admin.taghelpers.OrderItemsHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "OrderItemsHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_OrderItemsHelperFactory():
    return self

func jinit_OrderItemsHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_OrderItemsHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(OrderItemsHelperFactory.FACTORYNAME, OrderItemsHelperFactory.CLASSNAME, hashMap, pageContext)

