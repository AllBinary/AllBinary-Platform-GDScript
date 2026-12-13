# Generated Code Do Not Modify
# package taghelpers
class_name ValidatedViewHelperFactory
extends JObject

const jinterfaces_ValidatedViewHelperFactory = " TagHelperFactoryInterface "
const jclassname_ValidatedViewHelperFactory = "taghelpers.ValidatedViewHelperFactory"
static var CLASSNAME = "taghelpers.ValidationViewHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "taghelpers.ValidationViewHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_ValidatedViewHelperFactory():
    return self

func jinit_ValidatedViewHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_ValidatedViewHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(ValidatedViewHelperFactory.FACTORYNAME, ValidatedViewHelperFactory.CLASSNAME, hashMap, pageContext)

