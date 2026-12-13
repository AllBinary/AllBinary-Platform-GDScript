# Generated Code Do Not Modify
# package admin.taghelpers
class_name OrderItemsRequestHelperFactory
extends JObject

const jinterfaces_OrderItemsRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_OrderItemsRequestHelperFactory = "admin.taghelpers.OrderItemsRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.OrderItemsRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "OrderItemsRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_OrderItemsRequestHelperFactory():
    return self

func jinit_OrderItemsRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_OrderItemsRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(OrderItemsRequestHelperFactory.FACTORYNAME, OrderItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

