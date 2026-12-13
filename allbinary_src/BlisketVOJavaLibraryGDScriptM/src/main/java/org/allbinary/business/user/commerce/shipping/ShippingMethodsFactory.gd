# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping
class_name ShippingMethodsFactory
extends JObject

const jinterfaces_ShippingMethodsFactory = " "
const jclassname_ShippingMethodsFactory = "org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory"
var defaultShippingMethodInterface = null
var document = null
var shippingVector = null
static var SHIPPINGMETHODSFILEPATHSTRING = null
static func jget_SHIPPINGMETHODSFILEPATHSTRING():
    jclinit_ShippingMethodsFactory()
    return SHIPPINGMETHODSFILEPATHSTRING
static func jset_SHIPPINGMETHODSFILEPATHSTRING(value):
    jclinit_ShippingMethodsFactory()
    SHIPPINGMETHODSFILEPATHSTRING = value
    return value
static var SHIPPINGMETHODSFILENAME = "shippingMethods.xml"
static func jget_SHIPPINGMETHODSFILENAME():
    jclinit_ShippingMethodsFactory()
    return SHIPPINGMETHODSFILENAME
static func jset_SHIPPINGMETHODSFILENAME(value):
    jclinit_ShippingMethodsFactory()
    SHIPPINGMETHODSFILENAME = value
    return value

static var jclinitstate_ShippingMethodsFactory = false
static func jclinit_ShippingMethodsFactory():
    if jclinitstate_ShippingMethodsFactory:
        return
    jclinitstate_ShippingMethodsFactory = true
    jstaticinit0()

func jfields_ShippingMethodsFactory():
    return self

static func jstaticinit0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var sep = AbPathData.getInstance_0().SEPARATOR
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("generic")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("shipping")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return
    ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_ShippingMethodsFactory_2(abeClientInformation, storeFrontInterface):
    jclinit_ShippingMethodsFactory()
    super.jinit_JObject_0()
    self.jfields_ShippingMethodsFactory()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var sep = AbPathData.getInstance_0().SEPARATOR
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(URLGLOBALS.getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(storeFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(sep)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var abPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), ShippingMethodsFactory.SHIPPINGMETHODSFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var data = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(abPath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.document = DomDocumentHelper.create_1(data)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shippingVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nodeList = self.document.getElementsByTagName_1(ShippingMethodsData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var node = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var shippingMethodNodeChildren = node.getChildNodes_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var shippingMethodNameNode = DomSearchHelper.getNode_2(ShippingMethodData.NAME, shippingMethodNodeChildren)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var classNameNode = DomSearchHelper.getNode_2(DynamicObjectData.NAME, shippingMethodNameNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var shippingMethodClassName = DomNodeHelper.getTextNodeValue_1(classNameNode)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var shippingMethodInterface = AbeFactory.getInstance_0().getInstance_2(abeClientInformation, shippingMethodClassName)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.shippingVector.add_1(shippingMethodInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var defaultShippingMethodNameNode = DomSearchHelper.getNode_2(ShippingMethodData.DEFAULT, shippingMethodNameNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var defaultShippingMethodNameNodeValue = DomNodeHelper.getTextNodeValue_1(defaultShippingMethodNameNode)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if ((defaultShippingMethodNameNodeValue != null) and (J.s_compareTo_1(defaultShippingMethodNameNodeValue, ShippingMethodData.DEFAULT) == 0)):
                self.defaultShippingMethodInterface = shippingMethodInterface
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (self.shippingVector.size_0() < 1):
        self.defaultShippingMethodInterface = BasicWeightShippingModuleView.new().jinit_BasicWeightShippingModuleView_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.shippingVector.add_1(self.defaultShippingMethodInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.shippingVector.add_1(NoShippingModuleView.new().jinit_NoShippingModuleView_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_0():
    return self.shippingVector

func getDefaultInstance_0():
    return self.defaultShippingMethodInterface

