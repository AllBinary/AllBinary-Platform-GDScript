# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
class_name RequestWorkFlowFactory
extends JObject

const jinterfaces_RequestWorkFlowFactory = " "
const jclassname_RequestWorkFlowFactory = "org.allbinary.logic.control.workflow.RequestWorkFlowFactory"

func jfields_RequestWorkFlowFactory():
    return self

func jinit_RequestWorkFlowFactory_0():
    super.jinit_JObject_0()
    self.jfields_RequestWorkFlowFactory()
    pass
    return self

static func getInstance_4(request, response, servletConfig, servletContext):
    var httpRequest = request
    var requestCommand = httpRequest.getPathInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var index = J.s_indexOf_1(requestCommand, AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeName = J.s_substring_2(requestCommand, 0, index)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var requestName = J.s_substring_2(requestCommand, index, J.s_length_0(requestCommand))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return WorkFlowEntityFactory.getInstance_0().create2_0().get_2(requestName, storeName)

static func getInstance_2(hashMap, pageContext):
    var workFlowName = pageContext.getRequest_0().getParameter_1(WorkFlowData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeName = weblisketSession.getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return WorkFlowEntityFactory.getInstance_0().create2_0().get_2(workFlowName, storeName)

