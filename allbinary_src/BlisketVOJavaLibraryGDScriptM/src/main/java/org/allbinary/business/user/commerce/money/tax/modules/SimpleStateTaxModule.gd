# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.tax.modules
class_name SimpleStateTaxModule
extends JObject

const jinterfaces_SimpleStateTaxModule = " TaxModuleInterface "
const jclassname_SimpleStateTaxModule = "org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule"
var logUtil = null
var commonStrings = null
var streetAddress = null
var storeFrontInterface = null
var ALL = null
var STATETAXPATH = "/generic/taxes/"
var STATETAXFILE = "stateTaxation.xml"
var document = null

func jfields_SimpleStateTaxModule():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.ALL = CommonPhoneStrings.getInstance_0().STAR
    return self

func jinit_SimpleStateTaxModule_0():
    super.jinit_JObject_0()
    self.jfields_SimpleStateTaxModule()
    pass
    return self

func getTaxRate_2(streetAddress, storeFrontInterface):
    self.streetAddress = streetAddress
    self.storeFrontInterface = storeFrontInterface
    var fileAbPath = AbPath.new().jinit_AbPath_2((J.jstrs((J.jstrs((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH))) + J.jstrs(self.storeFrontInterface.getName_0()))) + J.jstrs(self.STATETAXPATH)), self.STATETAXFILE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var data = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(fileAbPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.document = DomDocumentHelper.create_1(data)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAX):
        self.logUtil.putF_3((J.jstrs("Tax Doc: ") + J.jstrs(XmlDocumentHelper.toString_1(self.document))), self, "getTaxRate")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var state = self.streetAddress.getState_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var country = self.streetAddress.getCountry_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    state = J.s_toUpperCase_0(state)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nodeList = self.document.getElementsByTagName_1(TaxData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var node = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var taxNodeChildren = node.getChildNodes_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var streetAddressNode = DomSearchHelper.getNode_2(StreetAddressData.NAME, taxNodeChildren)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var taxableStreetAddress = StreetAddress.new().jinit_StreetAddress_1(streetAddressNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var stringValidationUtil = StringValidationUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (((not stringValidationUtil.isEmpty_1(country)) and (not stringValidationUtil.isEmpty_1(taxableStreetAddress.getCountry_0()))) and (J.s_compareTo_1(country, taxableStreetAddress.getCountry_0()) == 0)):
                if (((state != null) and (taxableStreetAddress.getState_0() != null)) and (J.s_compareTo_1(state, taxableStreetAddress.getState_0()) == 0)):
                    var rateNode = DomSearchHelper.getNode_2(TaxData.RATE, taxNodeChildren)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var taxRate = DomNodeHelper.getTextNodeValue_1(rateNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var taxRateFloat = float((J.d_floatValue_0(float(taxRate)) * 0.01))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    return taxRateFloat
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return float(0)

func isValid_2(streetAddress, storeFrontInterface):
    while true:
        self.streetAddress = streetAddress
        self.storeFrontInterface = storeFrontInterface
        var fileAbPath = AbPath.new().jinit_AbPath_2((J.jstrs((J.jstrs((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH))) + J.jstrs(self.storeFrontInterface.getName_0()))) + J.jstrs(self.STATETAXPATH)), self.STATETAXFILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var data = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(fileAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.document = DomDocumentHelper.create_1(data)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAX):
            self.logUtil.putF_3((J.jstrs("Tax Doc: ") + J.jstrs(XmlDocumentHelper.toString_1(self.document))), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var country = self.streetAddress.getCountry_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rootNode = self.document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().NAME).item_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nodeList = self.document.getElementsByTagName_1(TaxData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var node = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var taxNodeChildren = node.getChildNodes_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var streetAddressNode = DomSearchHelper.getNode_2(StreetAddressData.NAME, taxNodeChildren)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAX):
                    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1("StreetAddress Node: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(streetAddressNode.getNodeName_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" Value: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(streetAddressNode.getNodeValue_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(" Number Of Children: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.appendint_1(streetAddressNode.getChildNodes_0().getLength_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var taxableStreetAddress = StreetAddress.new().jinit_StreetAddress_1(streetAddressNode)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var stringValidationUtil = StringValidationUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (((not stringValidationUtil.isEmpty_1(country)) and (not stringValidationUtil.isEmpty_1(taxableStreetAddress.getCountry_0()))) and (J.d_compareTo_1(taxableStreetAddress.getCountry_0(), self.ALL) == 0)):
                    return true
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (((not stringValidationUtil.isEmpty_1(country)) and (not stringValidationUtil.isEmpty_1(taxableStreetAddress.getCountry_0()))) and (J.s_compareTo_1(country, taxableStreetAddress.getCountry_0()) == 0)):
                    var state = self.streetAddress.getState_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (state != null):
                        return true
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

