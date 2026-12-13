# Generated Code Do Not Modify
# package admin.taghelpers
class_name UpdateOrderHelperFactory
extends JObject

const jinterfaces_UpdateOrderHelperFactory = " TagHelperFactoryInterface "
const jclassname_UpdateOrderHelperFactory = "admin.taghelpers.UpdateOrderHelperFactory"
static var CLASSNAME = "admin.taghelpers.UpdateOrderHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "UpdateOrderHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_UpdateOrderHelperFactory():
    return self

func jinit_UpdateOrderHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_UpdateOrderHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(UpdateOrderHelperFactory.FACTORYNAME, UpdateOrderHelperFactory.CLASSNAME, hashMap, pageContext)

