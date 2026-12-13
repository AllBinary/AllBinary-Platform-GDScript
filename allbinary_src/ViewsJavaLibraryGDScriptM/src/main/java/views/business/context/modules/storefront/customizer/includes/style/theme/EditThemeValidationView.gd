# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme
class_name EditThemeValidationView
extends ThemeCustomizerView

const jinterfaces_EditThemeValidationView = " ValidationComponentInterface "
const jclassname_EditThemeValidationView = "views.business.context.modules.storefront.customizer.includes.style.theme.EditThemeValidationView"
var logUtil = null

func jfields_EditThemeValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_EditThemeValidationView_1(transformInfoInterface):
    super.jinit_ThemeCustomizerView_1(transformInfoInterface)
    self.jfields_EditThemeValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var isValid = true
        var categoryFactoryInterface = StoreThemeCategoryFactory.new().jinit_StoreThemeCategoryFactory_1(getTransformInfoInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var categoryLoaderInterface = CategoryLoaderFactory.getInstance_1(categoryFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rootStoreThemeCategoryInterface = categoryFactoryInterface.getRootInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeThemeCategoryInterface = categoryLoaderInterface.getAll_1(rootStoreThemeCategoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.validationInterface = StoreThemeCategoryPathValidationView.new().jinit_StoreThemeCategoryPathValidationView_1(storeThemeCategoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        isValid = self.validationInterface.isValid_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var domNodeInterface = self.validationInterface
        var document = DomDocumentHelper.create_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        document.appendChild_1(domNodeInterface.toXmlNode_1(document))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var documentString = XmlDocumentHelper.toString_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.putF_3((J.jstrs("Setting Data: ") + J.jstrs(documentString)), self, self.commonStrings.CONSTRUCTOR)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        getTransformInfoInterface_0().setData_1(documentString)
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
        stringBuffer.append_1(self.validationInterface.validationInfo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68811 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68811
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

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

