# Generated Code Do Not Modify
# package admin.taghelpers
class_name PermissionItemsHelperFactory
extends JObject

const jinterfaces_PermissionItemsHelperFactory = " TagHelperFactoryInterface "
const jclassname_PermissionItemsHelperFactory = "admin.taghelpers.PermissionItemsHelperFactory"
static var CLASSNAME = "admin.taghelpers.PermissionItemsHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "PermissionItemsHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_PermissionItemsHelperFactory():
    return self

func jinit_PermissionItemsHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_PermissionItemsHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(PermissionItemsHelperFactory.FACTORYNAME, PermissionItemsHelperFactory.CLASSNAME, hashMap, pageContext)

