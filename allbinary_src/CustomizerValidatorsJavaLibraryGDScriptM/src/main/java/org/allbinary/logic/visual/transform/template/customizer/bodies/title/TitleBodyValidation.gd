# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies.title
class_name TitleBodyValidation
extends Validation

const jinterfaces_TitleBodyValidation = " DomNodeInterface "
const jclassname_TitleBodyValidation = "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation"
var logUtil = null
var body = null
var titleValidation = null

func jfields_TitleBodyValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TitleBodyValidation_0():
    super.jinit_Validation_0()
    self.jfields_TitleBodyValidation()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.body = stringUtil.EMPTY_STRING
    self.titleValidation = TitleNotRequiredValidation.new().jinit_TitleNotRequiredValidation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TitleBodyValidation_1_Document(document):
    super.jinit_Validation_0()
    self.jfields_TitleBodyValidation()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3(self.commonStrings.CONSTRUCTOR, self, "Constructor(document)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nodeList = document.getElementsByTagName_1(BodyData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var aBodyNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var aBodyValueNode = DomSearchHelper.getNode_2(DomData.jget_VALUE(), aBodyNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.body = DomNodeHelper.getTextNodeValue_1(aBodyValueNode)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var titleNode = DomSearchHelper.getNode_2(TitleData.getInstance_0().NAME, aBodyNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.titleValidation = TitleNotRequiredValidation.new().jinit_TitleNotRequiredValidation_1(titleNode)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if (index > 1):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    self.logUtil.putF_3("To Many Body Nodes", self, self.commonStrings.CONSTRUCTOR)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TitleBodyValidation_1_HashMap(hashMap):
    super.jinit_Validation_0()
    self.jfields_TitleBodyValidation()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3(self.commonStrings.START, self, "Constructor(hashmap)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(hashMap):
    self.body = hashMap.get_1(BodyData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleValidation = TitleNotRequiredValidation.new().jinit_TitleNotRequiredValidation_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    while true:
        var isValid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("TitleBodyValidation", self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isValidNotRequired_3(self.body, BodyData.getInstance_0().MIN, AbSqlData.MAXBLOB)):
            isValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(self.titleValidation.isValid_0())):
            isValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("TitleBodyValidation: ") + J.jstr(isValid)), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return isValid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            stringBuffer.append_1("Error: Data submitted is < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(BodyData.getInstance_0().MIN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" or > ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(AbSqlData.MAXBLOB)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70368 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70368
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func toXmlNode_1(document):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Title Body: ") + J.jstrs(self.body)), self, "toXmlNode(document)")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, BodyData.getInstance_0().NAME, self.body)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(self.titleValidation.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

