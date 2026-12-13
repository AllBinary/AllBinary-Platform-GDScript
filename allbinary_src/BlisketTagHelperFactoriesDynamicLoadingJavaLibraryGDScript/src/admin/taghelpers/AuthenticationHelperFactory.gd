# Generated Code Do Not Modify
# package admin.taghelpers
class_name AuthenticationHelperFactory
extends JObject

const jinterfaces_AuthenticationHelperFactory = " TagHelperFactoryInterface "
const jclassname_AuthenticationHelperFactory = "admin.taghelpers.AuthenticationHelperFactory"
static var CLASSNAME = "admin.taghelpers.AuthenticationHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "AuthenticationHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_AuthenticationHelperFactory():
    return self

func jinit_AuthenticationHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_AuthenticationHelperFactory()
    pass
    return self

func getInstance_2_HashMap_PageContext(hashMap, pageContext):
    return HelperFactory.getInstance_4(AuthenticationHelperFactory.FACTORYNAME, AuthenticationHelperFactory.CLASSNAME, hashMap, pageContext)

func getInstance_2_HashMap_HttpServletRequest(hashMap, httpServletRequest):
    return HelperFactory.getInstance_4(AuthenticationHelperFactory.FACTORYNAME, AuthenticationHelperFactory.CLASSNAME, hashMap, httpServletRequest)

