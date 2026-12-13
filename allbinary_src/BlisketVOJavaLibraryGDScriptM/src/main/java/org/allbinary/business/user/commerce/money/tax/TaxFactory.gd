# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.tax
class_name TaxFactory
extends JObject

const jinterfaces_TaxFactory = " "
const jclassname_TaxFactory = "org.allbinary.business.user.commerce.money.tax.TaxFactory"
var logUtil = null
var commonStrings = null
var TAXATIONFILENAME = "taxationMethod.xml"
static var instance = null
static func jget_instance():
    jclinit_TaxFactory()
    return instance
static func jset_instance(value):
    jclinit_TaxFactory()
    instance = value
    return value

static var jclinitstate_TaxFactory = false
static func jclinit_TaxFactory():
    if jclinitstate_TaxFactory:
        return
    jclinitstate_TaxFactory = true
    instance = TaxFactory.new().jinit_TaxFactory_0()

func jfields_TaxFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TaxFactory()
    return TaxFactory.instance

func jinit_TaxFactory_0():
    jclinit_TaxFactory()
    super.jinit_JObject_0()
    self.jfields_TaxFactory()
    pass
    return self

func getInstance_2(abeClientInformation, storeFrontInterface):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(URLGLOBALS.getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("generic")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("taxes")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var abPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), self.TAXATIONFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var data = CryptFileReader.new().jinit_CryptFileReader_2(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.ENCRYPTED_EXTENSION).get_1(abPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = DomDocumentHelper.create_1(data)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var taxNameNodeList = document.getElementsByTagName_1(TaxData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < taxNameNodeList.getLength_0()):
            var node = taxNameNodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var nodeList = node.getChildNodes_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (nodeList != null):
                var classNameNode = DomSearchHelper.getNode_2(DynamicObjectData.NAME, nodeList)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (classNameNode != null):
                    var className = DomNodeHelper.getTextNodeValue_1(classNameNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    return AbeFactory.getInstance_0().getInstance_2(abeClientInformation, className)
                else:
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAX):
                        self.logUtil.putF_3("Class Node Null", self, self.commonStrings.GET_INSTANCE)
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAX):
                    self.logUtil.putF_3("Tax Name Node Node Children", self, self.commonStrings.GET_INSTANCE)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return SimpleStateTaxModule.new().jinit_SimpleStateTaxModule_0()

