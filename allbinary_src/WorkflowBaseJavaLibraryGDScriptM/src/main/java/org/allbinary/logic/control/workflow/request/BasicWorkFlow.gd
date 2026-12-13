# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow.request
class_name BasicWorkFlow
extends JObject

const jinterfaces_BasicWorkFlow = " "
const jclassname_BasicWorkFlow = "org.allbinary.logic.control.workflow.request.BasicWorkFlow"
var logUtil = null
var commonStrings = null
var workFlowDoc = null
var workFlowName = null
var storeName = null

func jfields_BasicWorkFlow():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_BasicWorkFlow_0():
    super.jinit_JObject_0()
    self.jfields_BasicWorkFlow()
    self.workFlowName = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowDoc = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var workFlowNode = self.workFlowDoc.createElement_1(WorkFlowData.getInstance_0().WORKFLOW)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowDoc.appendChild_1(workFlowNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicWorkFlow_2(hashMap, pageContext):
    super.jinit_JObject_0()
    self.jfields_BasicWorkFlow()
    var weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeName = weblisketSession.getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var requestHashMap = RequestParams.new().jinit_RequestParams_1(pageContext).toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowName = requestHashMap.get_1(WorkFlowData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowDoc = DomDocumentHelper.create_1(requestHashMap.get_1(WorkFlowData.getInstance_0().DATA))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_BasicWorkFlow_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_BasicWorkFlow()
    self.workFlowName = hashMap.get_1(WorkFlowData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeName = hashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowDoc = DomDocumentHelper.create_1(hashMap.get_1(WorkFlowData.getInstance_0().DATA))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.workFlowName

func getStoreName_0():
    return self.storeName

func getKey_0():
    return getName_0()

func toVector_0():
    var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.workFlowName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(XmlDocumentHelper.toString_1(self.workFlowDoc))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(WorkFlowData.getInstance_0().NAME, self.workFlowName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(WorkFlowData.getInstance_0().DATA, XmlDocumentHelper.toString_1(self.workFlowDoc))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EntryData.getInstance_0().LASTMODIFIED, time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    while true:
        var hashMap = toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keySet = hashMap.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var node = document.createElement_1(WorkFlowData.getInstance_0().WORKFLOW)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nameArray = keySet.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(nameArray)
        if true:
            var index = 0
            while (index < size):
                var name = nameArray[index]
                var value = hashMap.get_1(name)
                if JThrowable.any_pending and JThrowable.pending != null: break
                node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, name, value))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlNode()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toXmlDoc_0():
    while true:
        return self.workFlowDoc
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlDoc()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isValid_0():
    while true:
        var returnBoolean = true
        if (self.workFlowName == null):
            returnBoolean = false
        return returnBoolean
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to validate", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.workFlowName == null):
            stringBuffer.append_1("No WorkFlow name specified.")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN71622 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN71622
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Getting Validation Info"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

