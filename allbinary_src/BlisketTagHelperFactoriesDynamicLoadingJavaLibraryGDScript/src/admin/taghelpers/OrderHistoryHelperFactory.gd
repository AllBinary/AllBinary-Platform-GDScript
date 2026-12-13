# Generated Code Do Not Modify
# package admin.taghelpers
class_name OrderHistoryHelperFactory
extends JObject

const jinterfaces_OrderHistoryHelperFactory = " TagHelperFactoryInterface "
const jclassname_OrderHistoryHelperFactory = "admin.taghelpers.OrderHistoryHelperFactory"
static var CLASSNAME = "admin.taghelpers.OrderHistoryHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "OrderHistoryHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_OrderHistoryHelperFactory():
    return self

func jinit_OrderHistoryHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_OrderHistoryHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(OrderHistoryHelperFactory.FACTORYNAME, OrderHistoryHelperFactory.CLASSNAME, hashMap, pageContext)

