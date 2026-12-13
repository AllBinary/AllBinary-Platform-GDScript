# Generated Code Do Not Modify
# package admin.taghelpers
class_name StoreFrontsRequestHelperFactory
extends JObject

const jinterfaces_StoreFrontsRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_StoreFrontsRequestHelperFactory = "admin.taghelpers.StoreFrontsRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.StoreFrontsRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "StoreFrontsRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_StoreFrontsRequestHelperFactory():
    return self

func jinit_StoreFrontsRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_StoreFrontsRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(StoreFrontsRequestHelperFactory.FACTORYNAME, StoreFrontsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

