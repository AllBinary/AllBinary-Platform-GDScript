# Generated Code Do Not Modify
# package admin.taghelpers
class_name StaticPagesHelperFactory
extends JObject

const jinterfaces_StaticPagesHelperFactory = " TagHelperFactoryInterface "
const jclassname_StaticPagesHelperFactory = "admin.taghelpers.StaticPagesHelperFactory"
static var CLASSNAME = "admin.taghelpers.StaticPagesHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "StaticPagesHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_StaticPagesHelperFactory():
    return self

func jinit_StaticPagesHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_StaticPagesHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    return HelperFactory.getInstance_4(StaticPagesHelperFactory.FACTORYNAME, StaticPagesHelperFactory.CLASSNAME, hashMap, pageContext)

