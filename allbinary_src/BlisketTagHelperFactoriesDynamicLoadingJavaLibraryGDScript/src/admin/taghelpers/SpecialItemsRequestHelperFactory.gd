# Generated Code Do Not Modify
# package admin.taghelpers
class_name SpecialItemsRequestHelperFactory
extends JObject

const jinterfaces_SpecialItemsRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_SpecialItemsRequestHelperFactory = "admin.taghelpers.SpecialItemsRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.SpecialItemsRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "SpecialItemsRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_SpecialItemsRequestHelperFactory():
    return self

func jinit_SpecialItemsRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_SpecialItemsRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(SpecialItemsRequestHelperFactory.FACTORYNAME, SpecialItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

