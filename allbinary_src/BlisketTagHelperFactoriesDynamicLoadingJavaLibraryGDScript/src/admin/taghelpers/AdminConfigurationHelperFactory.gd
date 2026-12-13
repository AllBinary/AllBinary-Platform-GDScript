# Generated Code Do Not Modify
# package admin.taghelpers
class_name AdminConfigurationHelperFactory
extends JObject

const jinterfaces_AdminConfigurationHelperFactory = " TagHelperFactoryInterface "
const jclassname_AdminConfigurationHelperFactory = "admin.taghelpers.AdminConfigurationHelperFactory"
static var CLASSNAME = "admin.taghelpers.AdminConfigurationHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "AdminConfigurationHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_AdminConfigurationHelperFactory():
    return self

func jinit_AdminConfigurationHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_AdminConfigurationHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(AdminConfigurationHelperFactory.FACTORYNAME, AdminConfigurationHelperFactory.CLASSNAME, hashMap, pageContext)

