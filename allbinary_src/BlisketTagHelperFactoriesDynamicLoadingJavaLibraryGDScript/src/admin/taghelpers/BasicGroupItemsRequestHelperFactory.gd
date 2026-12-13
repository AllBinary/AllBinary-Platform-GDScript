# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasicGroupItemsRequestHelperFactory
extends JObject

const jinterfaces_BasicGroupItemsRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_BasicGroupItemsRequestHelperFactory = "admin.taghelpers.BasicGroupItemsRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.BasicGroupItemsRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "BasicGroupItemsRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_BasicGroupItemsRequestHelperFactory():
    return self

func jinit_BasicGroupItemsRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasicGroupItemsRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(BasicGroupItemsRequestHelperFactory.FACTORYNAME, BasicGroupItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

