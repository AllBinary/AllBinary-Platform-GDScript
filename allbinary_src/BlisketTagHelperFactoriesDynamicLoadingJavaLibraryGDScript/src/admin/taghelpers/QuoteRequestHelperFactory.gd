# Generated Code Do Not Modify
# package admin.taghelpers
class_name QuoteRequestHelperFactory
extends JObject

const jinterfaces_QuoteRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_QuoteRequestHelperFactory = "admin.taghelpers.QuoteRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.QuoteRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "QuodeRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_QuoteRequestHelperFactory():
    return self

func jinit_QuoteRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_QuoteRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(QuoteRequestHelperFactory.FACTORYNAME, QuoteRequestHelperFactory.CLASSNAME, hashMap, pageContext)

