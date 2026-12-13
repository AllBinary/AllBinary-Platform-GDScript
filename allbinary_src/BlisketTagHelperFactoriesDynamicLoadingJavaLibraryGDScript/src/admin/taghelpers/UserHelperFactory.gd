# Generated Code Do Not Modify
# package admin.taghelpers
class_name UserHelperFactory
extends JObject

const jinterfaces_UserHelperFactory = " TagHelperFactoryInterface "
const jclassname_UserHelperFactory = "admin.taghelpers.UserHelperFactory"
static var CLASSNAME = "admin.taghelpers.UserHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "UserHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_UserHelperFactory():
    return self

func jinit_UserHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_UserHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(UserHelperFactory.FACTORYNAME, UserHelperFactory.CLASSNAME, hashMap, pageContext)

