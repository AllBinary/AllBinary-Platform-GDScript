# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasicTextEmailHelperFactory
extends JObject

const jinterfaces_BasicTextEmailHelperFactory = " TagHelperFactoryInterface "
const jclassname_BasicTextEmailHelperFactory = "admin.taghelpers.BasicTextEmailHelperFactory"
static var CLASSNAME = "admin.taghelpers.BasicTextEmailHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "BasicTextEmailHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_BasicTextEmailHelperFactory():
    return self

func jinit_BasicTextEmailHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasicTextEmailHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(BasicTextEmailHelperFactory.FACTORYNAME, BasicTextEmailHelperFactory.CLASSNAME, hashMap, pageContext)

