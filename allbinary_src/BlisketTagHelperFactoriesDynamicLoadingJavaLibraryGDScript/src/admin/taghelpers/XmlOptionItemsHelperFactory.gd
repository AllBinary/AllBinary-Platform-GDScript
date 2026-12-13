# Generated Code Do Not Modify
# package admin.taghelpers
class_name XmlOptionItemsHelperFactory
extends JObject

const jinterfaces_XmlOptionItemsHelperFactory = " TagHelperFactoryInterface "
const jclassname_XmlOptionItemsHelperFactory = "admin.taghelpers.XmlOptionItemsHelperFactory"
static var CLASSNAME = "admin.taghelpers.XmlOptionItemsHelper"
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

func jfields_XmlOptionItemsHelperFactory():
    return self

func jinit_XmlOptionItemsHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_XmlOptionItemsHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(XmlOptionItemsHelperFactory.FACTORYNAME, XmlOptionItemsHelperFactory.CLASSNAME, hashMap, pageContext)

