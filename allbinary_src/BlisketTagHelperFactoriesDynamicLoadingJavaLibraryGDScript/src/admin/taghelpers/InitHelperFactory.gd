# Generated Code Do Not Modify
# package admin.taghelpers
class_name InitHelperFactory
extends JObject

const jinterfaces_InitHelperFactory = " TagHelperFactoryInterface "
const jclassname_InitHelperFactory = "admin.taghelpers.InitHelperFactory"
static var CLASSNAME = "admin.taghelpers.InitHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "InitHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_InitHelperFactory():
    return self

func jinit_InitHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_InitHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(InitHelperFactory.FACTORYNAME, InitHelperFactory.CLASSNAME, hashMap, pageContext)

