# Generated Code Do Not Modify
# package admin.taghelpers
class_name StoreFrontHelperFactory
extends JObject

const jinterfaces_StoreFrontHelperFactory = " TagHelperFactoryInterface "
const jclassname_StoreFrontHelperFactory = "admin.taghelpers.StoreFrontHelperFactory"
static var CLASSNAME = "admin.taghelpers.StoreFrontHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "StoreFrontHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_StoreFrontHelperFactory():
    return self

func jinit_StoreFrontHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_StoreFrontHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(StoreFrontHelperFactory.FACTORYNAME, StoreFrontHelperFactory.CLASSNAME, hashMap, pageContext)

