# Generated Code Do Not Modify
# package admin.taghelpers
class_name OrderHistoryRequestHelperFactory
extends JObject

const jinterfaces_OrderHistoryRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_OrderHistoryRequestHelperFactory = "admin.taghelpers.OrderHistoryRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.OrderHistoryRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "OrderHistoryRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_OrderHistoryRequestHelperFactory():
    return self

func jinit_OrderHistoryRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_OrderHistoryRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(OrderHistoryRequestHelperFactory.FACTORYNAME, OrderHistoryRequestHelperFactory.CLASSNAME, hashMap, pageContext)

