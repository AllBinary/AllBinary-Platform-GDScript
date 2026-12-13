# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasicOptionItemsRequestHelperFactory
extends JObject

const jinterfaces_BasicOptionItemsRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_BasicOptionItemsRequestHelperFactory = "admin.taghelpers.BasicOptionItemsRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.BasicOptionItemsRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "BasicOptionItemsRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_BasicOptionItemsRequestHelperFactory():
    return self

func jinit_BasicOptionItemsRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasicOptionItemsRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(BasicOptionItemsRequestHelperFactory.FACTORYNAME, BasicOptionItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

