# Generated Code Do Not Modify
# package taghelpers
class_name InventoryHelperFactory
extends JObject

const jinterfaces_InventoryHelperFactory = " "
const jclassname_InventoryHelperFactory = "taghelpers.InventoryHelperFactory"
static var CLASSNAME = "taghelpers.InventoryHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "taghelpers.InventoryHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_InventoryHelperFactory():
    return self

func jinit_InventoryHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_InventoryHelperFactory()
    pass
    return self

static func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(InventoryHelperFactory.FACTORYNAME, InventoryHelperFactory.CLASSNAME, hashMap, pageContext)

