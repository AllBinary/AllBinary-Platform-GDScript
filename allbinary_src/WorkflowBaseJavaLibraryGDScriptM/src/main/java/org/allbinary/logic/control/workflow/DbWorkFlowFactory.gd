# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
class_name DbWorkFlowFactory
extends JObject

const jinterfaces_DbWorkFlowFactory = " "
const jclassname_DbWorkFlowFactory = "org.allbinary.logic.control.workflow.DbWorkFlowFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_DbWorkFlowFactory()
    return instance
static func jset_instance(value):
    jclinit_DbWorkFlowFactory()
    instance = value
    return value

static var jclinitstate_DbWorkFlowFactory = false
static func jclinit_DbWorkFlowFactory():
    if jclinitstate_DbWorkFlowFactory:
        return
    jclinitstate_DbWorkFlowFactory = true
    instance = DbWorkFlowFactory.new().jinit_DbWorkFlowFactory_0()

func jfields_DbWorkFlowFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_DbWorkFlowFactory()
    return DbWorkFlowFactory.instance

func jinit_DbWorkFlowFactory_0():
    jclinit_DbWorkFlowFactory()
    super.jinit_JObject_0()
    self.jfields_DbWorkFlowFactory()
    pass
    return self

func getInstance_2(abeClientInformation, hashMap):
    while true:
        var className = hashMap.get_1(DynamicObjectData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var params = J.jnewarray(1, null)
        var classes = J.jnewarray(1, null)
        classes[0] = J.d_getClass_0(hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        params[0] = hashMap
        var anyType = AbeFactory.getInstance_0().getInstance_4(abeClientInformation, className, classes, params)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68402 = WorkFlowWrapper.new().jinit_WorkFlowWrapper_1(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68402
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getInstance(HashMap)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getInstance(HashMap)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

