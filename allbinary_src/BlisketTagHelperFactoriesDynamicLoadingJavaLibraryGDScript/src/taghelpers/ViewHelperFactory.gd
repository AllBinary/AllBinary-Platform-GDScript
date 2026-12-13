# Generated Code Do Not Modify
# package taghelpers
class_name ViewHelperFactory
extends JObject

const jinterfaces_ViewHelperFactory = " TagHelperFactoryInterface "
const jclassname_ViewHelperFactory = "taghelpers.ViewHelperFactory"
static var CLASSNAME = "taghelpers.ViewHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "taghelpers.ViewHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_ViewHelperFactory():
    return self

func jinit_ViewHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_ViewHelperFactory()
    pass
    return self

func getInstance_2(propertiesHashMap, pageContext):
    return HelperFactory.getInstance_4(ViewHelperFactory.FACTORYNAME, ViewHelperFactory.CLASSNAME, propertiesHashMap, pageContext)

