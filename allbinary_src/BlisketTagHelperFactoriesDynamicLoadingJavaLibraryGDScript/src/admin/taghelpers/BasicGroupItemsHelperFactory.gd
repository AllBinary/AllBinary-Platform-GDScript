# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasicGroupItemsHelperFactory
extends JObject

const jinterfaces_BasicGroupItemsHelperFactory = " TagHelperFactoryInterface "
const jclassname_BasicGroupItemsHelperFactory = "admin.taghelpers.BasicGroupItemsHelperFactory"
static var CLASSNAME = "admin.taghelpers.BasicGroupItemsHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "BasicGroupItemsHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_BasicGroupItemsHelperFactory():
    return self

func jinit_BasicGroupItemsHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_BasicGroupItemsHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(BasicGroupItemsHelperFactory.FACTORYNAME, BasicGroupItemsHelperFactory.CLASSNAME, hashMap, pageContext)

