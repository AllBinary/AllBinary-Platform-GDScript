# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.generic.page
class_name PageValidationView
extends PageView

const jinterfaces_PageValidationView = " ValidationComponentInterface "
const jclassname_PageValidationView = "views.business.context.modules.storefront.customizer.generic.page.PageValidationView"
var logUtil = null

func jfields_PageValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PageValidationView_1(transformInfoInterface):
    super.jinit_PageView_1(transformInfoInterface)
    self.jfields_PageValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, "PageViewValidation()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var isValid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var pageObjectConfigInterface = getTransformInfoInterface_0().getObjectConfigInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var allViewsToBeModifiedVector = pageObjectConfigInterface.getGroupTransforms_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Views To Be Modified: ") + J.jstr(allViewsToBeModifiedVector.size_0())), self, "get(transformInfoInterface)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = allViewsToBeModifiedVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var transformInfoInterface = allViewsToBeModifiedVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var viewNameOfViewToBeModified = transformInfoInterface.getName_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(getTransformInfoInterface_0().getName_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" is modifying view: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(viewNameOfViewToBeModified)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "insert()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var httpTransformInfoInterface = getTransformInfoInterface_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var specifiedTransformInfoInterface = transformInfoEntityInterface.get_3(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(getTransformInfoInterface_0().getName_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" is adding data to view: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(viewNameOfViewToBeModified)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "insert()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var hashMap = StdUtil.getInstance_0().createHashMap_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var title = J.s_substring_1(specifiedTransformInfoInterface.getName_0(), J.d_length_0(getTransformInfoInterface_0().getStoreName_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.s_compareTo_1(title, "index") == 0):
                    hashMap.put_2(TitleData.getInstance_0().TEXT, (J.jstr(getTransformInfoInterface_0().getStoreName_0()) + J.jstrs(" - Home Page")))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    hashMap.put_2(TitleData.getInstance_0().TEXT, (J.jstrs((J.jstr(getTransformInfoInterface_0().getStoreName_0()) + J.jstrs(" -"))) + J.jstrs(title)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var pageValidation = PageValidation.new().jinit_PageValidation_1(hashMap)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if J.jsame(pageValidation.isValid_0(), false):
                    isValid = false
                if JThrowable.any_pending and JThrowable.pending != null: break
                if J.jsame(isValid, true):
                    var document = DomDocumentHelper.create_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    document.appendChild_1(pageValidation.toXmlNode_1(document))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var documentString = XmlDocumentHelper.toString_1(document)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(viewNameOfViewToBeModified)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(" is changing data in ")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(J.d_toString_0(specifiedTransformInfoInterface.getDataFilePath_0()))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(" to the following data:\n")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(documentString)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    CustomizerUtil.getInstance_0().write_2(specifiedTransformInfoInterface, documentString)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return isValid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var objectConfig = getTransformInfoInterface_0().getObjectConfigInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var httpTransformInfoInterface = getTransformInfoInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var allViewsToBeModifiedVector = objectConfig.getGroupTransforms_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = allViewsToBeModifiedVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var transformInfoInterface = allViewsToBeModifiedVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var viewNameOfViewToBeModified = transformInfoInterface.getName_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var specifiedTransformInfoInterface = transformInfoEntityInterface.get_3(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                var hashMap = StdUtil.getInstance_0().createHashMap_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var title = J.s_substring_1(specifiedTransformInfoInterface.getName_0(), J.d_length_0(getTransformInfoInterface_0().getStoreName_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.s_compareTo_1(title, "index") == 0):
                    hashMap.put_2(TitleData.getInstance_0().TEXT, (J.jstr(getTransformInfoInterface_0().getStoreName_0()) + J.jstrs(" - Home Page")))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    hashMap.put_2(TitleData.getInstance_0().TEXT, (J.jstrs((J.jstr(getTransformInfoInterface_0().getStoreName_0()) + J.jstrs(" -"))) + J.jstrs(title)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var pageValidation = PageValidation.new().jinit_PageValidation_1(hashMap)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if J.jsame(pageValidation.isValid_0(), false):
                    stringBuffer.append_1((J.jstrs("TransformInfo Name for PageValidation:") + J.jstrs(specifiedTransformInfoInterface.getName_0())))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1((J.jstrs("PageValidation:") + J.jstr(hashMap)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1((J.jstrs("PageValidation Info:") + J.jstr(pageValidation.validationInfo_0())))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN71798 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN71798
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "An auto generated page name was invalid."
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

