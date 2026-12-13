# Generated Code Do Not Modify
# package admin.taghelpers
class_name AdminConfigurationRequestHelperFactory
extends JObject

const jinterfaces_AdminConfigurationRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_AdminConfigurationRequestHelperFactory = "admin.taghelpers.AdminConfigurationRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.AdminConfigurationRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "AdminConfigurationRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_AdminConfigurationRequestHelperFactory():
    return self

func jinit_AdminConfigurationRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_AdminConfigurationRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(AdminConfigurationRequestHelperFactory.FACTORYNAME, AdminConfigurationRequestHelperFactory.CLASSNAME, hashMap, pageContext)

