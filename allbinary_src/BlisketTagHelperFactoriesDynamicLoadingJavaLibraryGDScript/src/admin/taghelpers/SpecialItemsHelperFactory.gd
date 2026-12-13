# Generated Code Do Not Modify
# package admin.taghelpers
class_name SpecialItemsHelperFactory
extends JObject

const jinterfaces_SpecialItemsHelperFactory = " TagHelperFactoryInterface "
const jclassname_SpecialItemsHelperFactory = "admin.taghelpers.SpecialItemsHelperFactory"
static var CLASSNAME = "admin.taghelpers.SpecialItemsHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "SpecialItemsHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_SpecialItemsHelperFactory():
    return self

func jinit_SpecialItemsHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_SpecialItemsHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(SpecialItemsHelperFactory.FACTORYNAME, SpecialItemsHelperFactory.CLASSNAME, hashMap, pageContext)

