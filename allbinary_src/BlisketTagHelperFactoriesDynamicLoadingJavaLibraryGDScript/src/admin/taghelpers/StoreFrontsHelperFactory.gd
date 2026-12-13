# Generated Code Do Not Modify
# package admin.taghelpers
class_name StoreFrontsHelperFactory
extends JObject

const jinterfaces_StoreFrontsHelperFactory = " TagHelperFactoryInterface "
const jclassname_StoreFrontsHelperFactory = "admin.taghelpers.StoreFrontsHelperFactory"
static var CLASSNAME = "admin.taghelpers.StoreFrontsHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "StoreFrontsHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_StoreFrontsHelperFactory():
    return self

func jinit_StoreFrontsHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_StoreFrontsHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(StoreFrontsHelperFactory.FACTORYNAME, StoreFrontsHelperFactory.CLASSNAME, hashMap, pageContext)

