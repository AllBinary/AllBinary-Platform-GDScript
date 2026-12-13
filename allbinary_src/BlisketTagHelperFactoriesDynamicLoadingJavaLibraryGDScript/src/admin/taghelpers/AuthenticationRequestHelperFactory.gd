# Generated Code Do Not Modify
# package admin.taghelpers
class_name AuthenticationRequestHelperFactory
extends JObject

const jinterfaces_AuthenticationRequestHelperFactory = " TagHelperFactoryInterface "
const jclassname_AuthenticationRequestHelperFactory = "admin.taghelpers.AuthenticationRequestHelperFactory"
static var CLASSNAME = "admin.taghelpers.AuthenticationRequestHelper"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value
static var FACTORYNAME = "AuthenticationRequestHelperFactory"
static func jget_FACTORYNAME():
    return FACTORYNAME
static func jset_FACTORYNAME(value):
    FACTORYNAME = value
    return value

func jfields_AuthenticationRequestHelperFactory():
    return self

func jinit_AuthenticationRequestHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_AuthenticationRequestHelperFactory()
    pass
    return self

func getInstance_2_HashMap_PageContext(hashMap, pageContext):
    return HelperFactory.getInstance_4(AuthenticationRequestHelperFactory.FACTORYNAME, AuthenticationRequestHelperFactory.CLASSNAME, hashMap, pageContext)

func getInstance_2_HashMap_HttpServletRequest(hashMap, httpServletRequest):
    return HelperFactory.getInstance_4(AuthenticationRequestHelperFactory.FACTORYNAME, AuthenticationRequestHelperFactory.CLASSNAME, hashMap, httpServletRequest)

