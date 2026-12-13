# Generated Code Do Not Modify
# package admin.taghelpers
class_name HelperFactory
extends JObject

const jinterfaces_HelperFactory = " "
const jclassname_HelperFactory = "admin.taghelpers.HelperFactory"
var logUtil = null

func jfields_HelperFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_HelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_HelperFactory()
    pass
    return self

static func getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest(abeClientInformation, factoryName, className, hashMap, httpServletRequest):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var params = J.jnewarray(2, null)
        var classes = J.jnewarray(2, null)
        var abeFactory = AbeFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[0] = J.d_getClass_0(hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[1] = abeFactory.getClass_2(abeClientInformation, "javax.servlet.http.HttpServletRequest")
        if JThrowable.any_pending and JThrowable.pending != null: break
        params[0] = hashMap
        params[1] = httpServletRequest
        var anyType = abeFactory.getInstance_4(abeClientInformation, className, classes, params)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return anyType
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        var error = (J.jstrs((J.jstrs((J.jstrs("Failed To Get Instance Args: HashMap=") + J.jstrs(J.d_toString_0(hashMap)))) + J.jstrs(" HttpServletRequest="))) + J.jstr(httpServletRequest))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            logUtil.put_4(error, (J.jstrs(factoryName) + J.jstrs("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed To Get Instance"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            logUtil.put_4(error, (J.jstrs(factoryName) + J.jstrs("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getInstance_5_AbeClientInformationInterface_String_String_HashMap_PageContext(abeClientInformation, factoryName, className, hashMap, pageContext):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var params = J.jnewarray(2, null)
        var classes = J.jnewarray(2, null)
        var abeFactory = AbeFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[0] = J.d_getClass_0(hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[1] = abeFactory.getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext")
        if JThrowable.any_pending and JThrowable.pending != null: break
        params[0] = hashMap
        params[1] = pageContext
        var anyType = abeFactory.getInstance_4(abeClientInformation, className, classes, params)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return anyType
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var error = (J.jstrs((J.jstrs((J.jstrs("Failed To Get Instance Args: HashMap=") + J.jstrs(J.d_toString_0(hashMap)))) + J.jstrs(" PageContext="))) + J.jstr(pageContext))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(error, (J.jstrs(factoryName) + J.jstrs("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, (J.jstrs(factoryName) + J.jstrs("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getInstance_6(abeClientInformation, factoryName, className, hashMap, specialhashMap, pageContext):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var params = J.jnewarray(3, null)
        var classes = J.jnewarray(3, null)
        var abeFactory = AbeFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[0] = J.d_getClass_0(hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[1] = J.d_getClass_0(specialhashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        classes[2] = abeFactory.getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext")
        if JThrowable.any_pending and JThrowable.pending != null: break
        params[0] = hashMap
        params[1] = specialhashMap
        params[2] = pageContext
        var anyType = abeFactory.getInstance_4(abeClientInformation, className, classes, params)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return anyType
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var error = (J.jstrs((J.jstrs((J.jstrs("Failed To Get Instance Args: HashMap=") + J.jstrs(J.d_toString_0(hashMap)))) + J.jstrs(" PageContext="))) + J.jstr(pageContext))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(error, (J.jstrs(factoryName) + J.jstrs("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, (J.jstrs(factoryName) + J.jstrs("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getInstance_3(abeClientInformation, factoryName, className):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var anyType = AbeFactory.getInstance_0().getInstance_2(abeClientInformation, className)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return anyType
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, (J.jstrs(factoryName) + J.jstrs("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, (J.jstrs(factoryName) + J.jstrs("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

