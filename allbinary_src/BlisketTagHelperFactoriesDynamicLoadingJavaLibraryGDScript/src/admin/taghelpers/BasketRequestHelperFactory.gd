# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasketRequestHelperFactory
extends JObject

const jinterfaces_BasketRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_BasketRequestHelperFactory = "admin.taghelpers.BasketRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.BasketRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "BasketRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_BasketRequestHelperFactory():
    return self

func jinit_BasketRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasketRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(BasketRequestHelperFactory.FACTORYNAME, BasketRequestHelperFactory.CLASSNAME, hashMap, pageContext)

