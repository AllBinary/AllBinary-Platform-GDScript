# Generated Code Do Not Modify
# package admin.taghelpers
class_name InventoryRequestHelperFactory
extends JObject

const jinterfaces_InventoryRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_InventoryRequestHelperFactory = "admin.taghelpers.InventoryRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.InventoryRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "InventoryRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_InventoryRequestHelperFactory():
    return self

func jinit_InventoryRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_InventoryRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(InventoryRequestHelperFactory.FACTORYNAME, InventoryRequestHelperFactory.CLASSNAME, hashMap, pageContext)

