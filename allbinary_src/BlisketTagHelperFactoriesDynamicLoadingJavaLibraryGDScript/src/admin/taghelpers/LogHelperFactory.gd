# Generated Code Do Not Modify
# package admin.taghelpers
class_name LogHelperFactory
extends JObject

const jinterfaces_LogHelperFactory = " TagHelperFactoryInterface "
const jclassname_LogHelperFactory = "admin.taghelpers.LogHelperFactory"
static var CLASSNAME = "admin.taghelpers.LogHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "LogelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_LogHelperFactory():
    return self

func jinit_LogHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_LogHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(LogHelperFactory.FACTORYNAME, LogHelperFactory.CLASSNAME, hashMap, pageContext)

