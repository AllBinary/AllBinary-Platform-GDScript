# Generated Code Do Not Modify
# package admin.taghelpers
class_name AuthenticationHelperUtil
extends JObject

const jinterfaces_AuthenticationHelperUtil = " "
const jclassname_AuthenticationHelperUtil = "admin.taghelpers.AuthenticationHelperUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_AuthenticationHelperUtil()
    return instance
static func jset_instance(value):
    jclinit_AuthenticationHelperUtil()
    instance = value
    return value

static var jclinitstate_AuthenticationHelperUtil = false
static func jclinit_AuthenticationHelperUtil():
    if jclinitstate_AuthenticationHelperUtil:
        return
    jclinitstate_AuthenticationHelperUtil = true
    instance = AuthenticationHelperUtil.new().jinit_AuthenticationHelperUtil_0()

func jfields_AuthenticationHelperUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AuthenticationHelperUtil_0():
    jclinit_AuthenticationHelperUtil()
    super.jinit_JObject_0()
    self.jfields_AuthenticationHelperUtil()
    return self

static func getInstance_0():
    jclinit_AuthenticationHelperUtil()
    return AuthenticationHelperUtil.instance

func isAuthorized_2(authenticationHelper, filePath):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
        self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstrs(filePath)), self, "isAuthorized()")
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var endIndex = HttpRequestUtil.getInstance_0().getLastSeparatorIndex_1(filePath)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var fullPath = AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs(J.s_substring_2(filePath, 0, endIndex))), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var downloadFilePermissions = HttpFilePermissions.new().jinit_HttpFilePermissions_1(fullPath)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var userRoles = downloadFilePermissions.getUserRoles_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var userRole = authenticationHelper.getRole_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var basicUserRole = userRole.getBasicUserRole_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if userRoles.contains_1(basicUserRole):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Authorized", self, "isAuthorized()")
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Not Authorized: ") + J.jstrs(J.d_toString_0(basicUserRole))), self, "isAuthorized()")
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

