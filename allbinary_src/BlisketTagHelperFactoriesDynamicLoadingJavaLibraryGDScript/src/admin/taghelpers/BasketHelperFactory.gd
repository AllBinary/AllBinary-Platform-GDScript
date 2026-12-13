# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasketHelperFactory
extends JObject

const jinterfaces_BasketHelperFactory = " TagHelperFactoryInterface "
const jclassname_BasketHelperFactory = "admin.taghelpers.BasketHelperFactory"
static var CLASSNAME = "admin.taghelpers.BasketHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "BasketHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_BasketHelperFactory():
    return self

func jinit_BasketHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasketHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(BasketHelperFactory.FACTORYNAME, BasketHelperFactory.CLASSNAME, hashMap, pageContext)

