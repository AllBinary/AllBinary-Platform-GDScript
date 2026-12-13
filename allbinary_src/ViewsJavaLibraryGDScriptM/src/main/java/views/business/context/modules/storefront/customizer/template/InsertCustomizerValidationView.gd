# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template
class_name InsertCustomizerValidationView
extends HttpStoreComponentView

const jinterfaces_InsertCustomizerValidationView = " ValidationComponentInterface "
const jclassname_InsertCustomizerValidationView = "views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView"
var logUtil = null
var viewName = null

func jfields_InsertCustomizerValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InsertCustomizerValidationView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_InsertCustomizerValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var requestHashMap = RequestParams.new().jinit_RequestParams_1(getPageContext_0()).toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.viewName = requestHashMap.get_1(TransformInfoData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Started Validation", self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var isValid = true
        if StringValidationUtil.getInstance_0().isEmpty_1(self.viewName):
            isValid = false
        else:
            var objectConfig = NoTemplateTransformInfoObjectConfig.new().jinit_NoTemplateTransformInfoObjectConfig_2(getTransformInfoInterface_0(), getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var componentVector = objectConfig.getGroupTransforms_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = componentVector.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("Pointing ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.appendint_1(componentVector.size_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" Components")
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    var transformInfo = componentVector.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var transformInfoName = transformInfo.getName_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                        self.logUtil.putF_3((J.jstrs("Setting Template Component with ViewName: ") + J.jstrs(transformInfoName)), self, self.commonStrings.IS_VALID)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var componentInterface = TransformFactory.getInstance_0().getInstance_3(self.abeClientInformation, transformInfoName, getTransformInfoInterface_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var templateViewObjectConfig = InsertTemplateCustomizerTransformInfoObjectConfig.new().jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2(componentInterface.getTransformInfoInterface_0(), componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var storeName = getTransformInfoInterface_0().getStoreName_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var endIndex = (((int(J.s_indexOf_1(self.viewName, storeName) + J.s_length_0(storeName)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var storePrepend = J.s_substring_2(self.viewName, 0, endIndex)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var viewNamePostfix = J.s_substring_2(self.viewName, endIndex, J.s_length_0(self.viewName))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var newViewNameStringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    newViewNameStringBuffer.append_1(storePrepend)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var commonSeps = CommonSeps.getInstance_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var transformInfosData = TransformInfosData.getInstance_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(transformInfoName, transformInfosData.SMALL_PREVIEW) >= 0):
                        newViewNameStringBuffer.append_1(commonSeps.SPACE)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        newViewNameStringBuffer.append_1(transformInfosData.SMALL_PREVIEW)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    elif (J.s_indexOf_1(transformInfoName, transformInfosData.PREVIEW) >= 0):
                        newViewNameStringBuffer.append_1(commonSeps.SPACE)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        newViewNameStringBuffer.append_1(transformInfosData.PREVIEW)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    newViewNameStringBuffer.append_1(commonSeps.SPACE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    newViewNameStringBuffer.append_1(viewNamePostfix)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(transformInfoName, GeneratorTransformInfoData.NAME) >= 0):
                        newViewNameStringBuffer.append_1(commonSeps.SPACE)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        newViewNameStringBuffer.append_1(GeneratorTransformInfoData.NAME)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var newViewName = J.d_toString_0(newViewNameStringBuffer)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1("Template Component: ")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(transformInfoName)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1("\n Now Pointing To View Name: ")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(newViewName)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    templateViewObjectConfig.set_1(newViewName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1("Template Component: ")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(transformInfoName)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1("\n with ObjectConfig: ")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        stringBuffer.append_1(J.d_toString_0(templateViewObjectConfig))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1(templateViewObjectConfig)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var updatedTransformInfoHashMap = componentInterface.getTransformInfoInterface_0().toHashMap_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    TransformInfoEntityBuilder.getInstance_0().update_1(updatedTransformInfoHashMap)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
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
        stringBuffer.append_1("Error: Template Name Is Empty.")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN71630 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN71630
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

func view_0():
    return ValidationOnlyTempUtil.getInstance_0().view_1(self)

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

