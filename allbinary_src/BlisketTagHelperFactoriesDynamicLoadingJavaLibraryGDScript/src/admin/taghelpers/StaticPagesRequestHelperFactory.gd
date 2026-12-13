# Generated Code Do Not Modify
# package admin.taghelpers
class_name StaticPagesRequestHelperFactory
extends JObject

const jinterfaces_StaticPagesRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_StaticPagesRequestHelperFactory = "admin.taghelpers.StaticPagesRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.StaticPagesRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "StaticPagesRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_StaticPagesRequestHelperFactory():
    return self

func jinit_StaticPagesRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_StaticPagesRequestHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(StaticPagesRequestHelperFactory.FACTORYNAME, StaticPagesRequestHelperFactory.CLASSNAME, hashMap, pageContext)

