# Generated Code Do Not Modify
# package admin.taghelpers
class_name QuoteHelperFactory
extends JObject

const jinterfaces_QuoteHelperFactory = " TagHelperFactoryInterface "
const jclassname_QuoteHelperFactory = "admin.taghelpers.QuoteHelperFactory"
static var CLASSNAME = "admin.taghelpers.QuoteHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "QuoteHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_QuoteHelperFactory():
    return self

func jinit_QuoteHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_QuoteHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(QuoteHelperFactory.FACTORYNAME, QuoteHelperFactory.CLASSNAME, hashMap, pageContext)

