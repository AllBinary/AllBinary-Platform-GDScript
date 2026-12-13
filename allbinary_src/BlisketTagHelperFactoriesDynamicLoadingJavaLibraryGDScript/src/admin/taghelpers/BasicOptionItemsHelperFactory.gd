# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasicOptionItemsHelperFactory
extends JObject

const jinterfaces_BasicOptionItemsHelperFactory = " TagHelperFactoryInterface "
const jclassname_BasicOptionItemsHelperFactory = "admin.taghelpers.BasicOptionItemsHelperFactory"
static var CLASSNAME = "admin.taghelpers.BasicOptionItemsHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "BasicOptionItemsHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_BasicOptionItemsHelperFactory():
    return self

func jinit_BasicOptionItemsHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasicOptionItemsHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(BasicOptionItemsHelperFactory.FACTORYNAME, BasicOptionItemsHelperFactory.CLASSNAME, hashMap, pageContext)

