# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data
class_name TransformStoreDocument
extends TransformHttpRequestDocument

const jinterfaces_TransformStoreDocument = " "
const jclassname_TransformStoreDocument = "org.allbinary.logic.visual.transform.data.TransformStoreDocument"
var logUtil = null

func jfields_TransformStoreDocument():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransformStoreDocument_2(pageContext, weblisketSession):
    super.jinit_TransformHttpRequestDocument_2(pageContext, weblisketSession)
    self.jfields_TransformStoreDocument()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        var storeName = weblisketSession.getStoreName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Using Session StoreName: ") + J.jstrs(storeName)), self, self.commonStrings.CONSTRUCTOR)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        getBaseNode_0().appendChild_1(StoreFrontViewFactory.getInstance_1(storeName).toXmlNode_1(getDoc_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        getBaseNode_0().appendChild_1(RequestParams.new().jinit_RequestParams_1(pageContext.getRequest_0()).toXmlNode_1(getDoc_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformStoreDocument_1(searchRequest):
    super.jinit_TransformHttpRequestDocument_1(searchRequest)
    self.jfields_TransformStoreDocument()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        getBaseNode_0().appendChild_1(StoreFrontViewFactory.getInstance_1(searchRequest.getStoreFront_0().getName_0()).toXmlNode_1(getDoc_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        getBaseNode_0().appendChild_1(searchRequest.getParams_0().getParamsNode_1(getDoc_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

