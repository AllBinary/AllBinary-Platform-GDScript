# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
class_name ThemeValidation
extends JObject

const jinterfaces_ThemeValidation = " ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface "
const jclassname_ThemeValidation = "org.allbinary.logic.visual.theme.ThemeValidation"
var logUtil = null
var commonStrings = null
var transformInfoInterface = null
var styleValidationInterface = null
var themeName = null
var themePreviewImageName = null
var webAppAbPath = null
var categoryAbPath = null
var fileAbPath = null

func jfields_ThemeValidation():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ThemeValidation_3(transformInfoInterface, cssStyleValidation, categoryThemePath):
    super.jinit_JObject_0()
    self.jfields_ThemeValidation()
    self.transformInfoInterface = transformInfoInterface
    var pathData = AbPathData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pathUtil = PathUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryAbPath = pathUtil.removeNameFromPath_1(categoryThemePath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.themeName = pathData.getNameFromPath_1(categoryThemePath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.styleValidationInterface = cssStyleValidation
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ThemeValidation_2_TransformInfoInterface_HashMap(transformInfoInterface, hashMap):
    super.jinit_JObject_0()
    self.jfields_ThemeValidation()
    self.transformInfoInterface = transformInfoInterface
    var categoryThemeAbPath = AbPath.new().jinit_AbPath_2(hashMap.get_1(ThemeData.getInstance_0().PATH), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pathData = AbPathData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var pathUtil = PathUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryAbPath = pathUtil.removeNameFromPath_1(J.d_toString_0(categoryThemeAbPath))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.themeName = pathData.getNameFromPath_1(J.d_toString_0(categoryThemeAbPath))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("CategoryThemePath: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(J.d_toString_0(categoryThemeAbPath))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(" & CategoryPath: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(J.d_toString_0(self.categoryAbPath))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(" & ThemeName: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(self.themeName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3("Http Request Constructor", self, J.d_toString_0(stringBuffer))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ThemeValidation_2_StoreThemeCategoryInterface_Node(storeThemeCategoryInterface, node):
    super.jinit_JObject_0()
    self.jfields_ThemeValidation()
    self.transformInfoInterface = storeThemeCategoryInterface.getTransformInfoInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.categoryAbPath = storeThemeCategoryInterface.getPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var themeNameNode = DomSearchHelper.getNode_2(ThemeData.getInstance_0().NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var valueNode = DomSearchHelper.getNode_2(DomData.jget_VALUE(), themeNameNode.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.themeName = DomNodeHelper.getTextNodeValue_1(valueNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var previewImageNameNode = DomSearchHelper.getNode_2(ThemeData.getInstance_0().PREVIEW_IMAGE_NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var previewImageNameValueNode = DomSearchHelper.getNode_2(DomData.jget_VALUE(), previewImageNameNode.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.themePreviewImageName = DomNodeHelper.getTextNodeValue_1(previewImageNameValueNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.webAppAbPath = storeThemeCategoryInterface.getWebAppPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_1(storeThemeCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    var categoryFactoryInterface = StoreThemeCategoryFactory.new().jinit_StoreThemeCategoryFactory_1(getTransformInfoInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var categoryLoaderInterface = CategoryLoaderFactory.getInstance_1(categoryFactoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rootStoreThemeCategoryInterface = categoryFactoryInterface.getRootInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    init_1(rootStoreThemeCategoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_1(storeThemeCategoryInterface):
    self.fileAbPath = AbPath.new().jinit_AbPath_2((J.jstrs(J.d_toString_0(storeThemeCategoryInterface.getRootFilePath_0())) + J.jstrs(J.d_toString_0(self.categoryAbPath))), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.webAppAbPath = storeThemeCategoryInterface.getWebAppPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTransformInfoInterface_0():
    return self.transformInfoInterface

func getName_0():
    return self.themeName

func getPreviewImageName_0():
    return self.themePreviewImageName

func getPreviewImagePath_0():
    return (J.jstrs(J.d_toString_0(self.webAppAbPath)) + J.jstrs(J.d_toString_0(self.categoryAbPath)))

func getPath_0():
    return J.d_toString_0(self.categoryAbPath)

func getCssStyleValidation_0():
    if (self.styleValidationInterface == null):
        var cssStyleFileAbPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(self.fileAbPath), (J.jstrs((J.jstrs(self.themeName) + J.jstrs(AbPathData.getInstance_0().EXTENSION_SEP))) + J.jstr(CategoryData.getInstance_0().UNCRYPTED_EXTENSION)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var cryptFileReader = CryptFileReader.new().jinit_CryptFileReader_2(CategoryData.getInstance_0().UNCRYPTED_EXTENSION, CategoryData.getInstance_0().ENCRYPTED_EXTENSION)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var document = DomDocumentHelper.create_1(cryptFileReader.get_1(cssStyleFileAbPath))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.styleValidationInterface = CssStyleValidation.new().jinit_CssStyleValidation_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.styleValidationInterface

func isValid_0():
    while true:
        var isValid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isValidRequired_3(J.d_toString_0(self.categoryAbPath), AbSqlData.MINSTRING, AbSqlData.MAXSTRING)):
            isValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isValidRequired_3(self.themeName, AbSqlData.MINSTRING, AbSqlData.MAXSTRING)):
            isValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not J.d_booleanValue_0(getCssStyleValidation_0().isValid_0())):
            isValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("End: ") + J.jstr(isValid)), self, self.commonStrings.IS_VALID)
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
        stringBuffer.append_1("Theme Validation Error")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN73262 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN73262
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

func getKey_0():
    return getName_0()

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getPreviewImageName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getPreviewImagePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func toHashMap_0():
    var themeData = ThemeData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(themeData.NAME, getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(themeData.PATH, getPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(themeData.PREVIEW_IMAGE_NAME, getPreviewImageName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(themeData.PREVIEW_IMAGE_PATH, getPreviewImagePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = ModDomHelper.createNameValueNodes_3(document, ThemeData.getInstance_0().NAME, toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var domNodeInterface = getCssStyleValidation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(domNodeInterface.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

