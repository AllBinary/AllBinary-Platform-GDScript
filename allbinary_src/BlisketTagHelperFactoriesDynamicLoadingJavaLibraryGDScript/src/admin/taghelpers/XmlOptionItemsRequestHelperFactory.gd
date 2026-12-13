# Generated Code Do Not Modify
# package admin.taghelpers
class_name XmlOptionItemsRequestHelperFactory
extends JObject

const jinterfaces_XmlOptionItemsRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_XmlOptionItemsRequestHelperFactory = "admin.taghelpers.XmlOptionItemsRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.XmlOptionItemsRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "XmlOptionHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_XmlOptionItemsRequestHelperFactory():
    return self

func jinit_XmlOptionItemsRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_XmlOptionItemsRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(XmlOptionItemsRequestHelperFactory.FACTORYNAME, XmlOptionItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

