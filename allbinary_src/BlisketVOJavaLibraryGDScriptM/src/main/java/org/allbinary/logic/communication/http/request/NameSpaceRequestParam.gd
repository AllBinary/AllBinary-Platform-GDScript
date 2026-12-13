# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
class_name NameSpaceRequestParam
extends JObject

const jinterfaces_NameSpaceRequestParam = " "
const jclassname_NameSpaceRequestParam = "org.allbinary.logic.communication.http.request.NameSpaceRequestParam"
var logUtil = null
var nameSpaceVector = null
var nameSpacePropertiesHashMap = null
var value = null

func jfields_NameSpaceRequestParam():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_NameSpaceRequestParam_2(nameSpace, value):
    super.jinit_JObject_0()
    self.jfields_NameSpaceRequestParam()
    self.nameSpaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.nameSpacePropertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.value = value
    var beginIndex = J.s_indexOf_1(nameSpace, NameSpaceRequestParamData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (beginIndex < 0):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not a NameSpaceRequest"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var packages = J.s_substring_1(nameSpace, (((int((((int(beginIndex + J.d_length_0(NameSpaceRequestParamData.NAME)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.d_length_0(NameSpaceRequestParamData.SEP)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var sepTokenizer = Tokenizer.new().jinit_Tokenizer_1(NameSpaceRequestParamData.SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nameSpaceWithPropertiesVector = sepTokenizer.getTokensFromString_2(packages, BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs("\nSep Tokens: ") + J.jstrs(J.d_toString_0(nameSpaceWithPropertiesVector))), self, "NameSpaceRequestParam()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nameSpaceAndPropertiesTokenizer = Tokenizer.new().jinit_Tokenizer_1(NameSpaceRequestParamData.PROPERTIES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var packageIndex = 0
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var index = 0
    var size = nameSpaceWithPropertiesVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while (index < size):
        var jtemp3 = index
        index = J.jint(index + 1)
        var nameSpaceWithProperties = nameSpaceWithPropertiesVector.get_1(jtemp3)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        list.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var nameSpaceAndPropertiesVector = nameSpaceAndPropertiesTokenizer.getTokensFromString_2(nameSpaceWithProperties, list)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
            self.logUtil.putF_3((J.jstrs("\nPackageName and PackageName Properties Tokens: ") + J.jstrs(J.d_toString_0(nameSpaceAndPropertiesVector))), self, "NameSpaceRequestParam()")
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if (nameSpaceAndPropertiesVector.size_0() > 0):
            var packageName = nameSpaceAndPropertiesVector.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if (packageName == null):
                JThrowable.jraise(Exception.new().jinit_Exception_1("Package Name Is Null"))
                return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.nameSpaceVector.add_1(packageName)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if (nameSpaceAndPropertiesVector.size_0() > 1):
                var properties = nameSpaceAndPropertiesVector.get_1(1)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                var packagePropertiesHashMap = generatePackagePropertiesHashMap_1(properties)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                self.nameSpacePropertiesHashMap.put_2(Integer.toString_1(packageIndex), packagePropertiesHashMap)
                if JThrowable.any_pending and JThrowable.pending != null: return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            packageIndex = J.jint(packageIndex + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs("NameSpace: ") + J.jstrs(J.d_toString_0(self.nameSpaceVector))), self, "NameSpaceRequestParam()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getPackages_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs("NameSpace: ") + J.jstrs(J.d_toString_0(self.nameSpaceVector))), self, "getPackages()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.nameSpaceVector

func getPackageProperties_1(packageIndex):
    var packagePropertiesHashMap = self.nameSpacePropertiesHashMap.get_1(Integer.toString_1(packageIndex))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (packagePropertiesHashMap == null):
        packagePropertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs("Package Properties: ") + J.jstrs(J.d_toString_0(packagePropertiesHashMap))), self, "getPackagesProperties()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return packagePropertiesHashMap

func getValue_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs("\nValue: ") + J.jstrs(self.value)), self, "getValue()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.value

func generatePackagePropertiesHashMap_1(properties):
    var propertiesTokenizer = Tokenizer.new().jinit_Tokenizer_1(NameSpaceRequestParamData.PROPERTIESSEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var packagePropertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertyVector = propertiesTokenizer.getTokensFromString_2(properties, BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertyTokenizer = Tokenizer.new().jinit_Tokenizer_1(HtmlNameMathData.getInstance_0().EQUALS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var index = 0
    var size = propertyVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while (index < size):
        var property = propertyVector.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        list.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var propertyNameValueVector = propertyTokenizer.getTokensFromString_2(property, list)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var index2 = 0
        while (index2 < propertyNameValueVector.size_0()):
            var jtemp12 = index2
            index2 = J.jint(index2 + 1)
            var propertyName = propertyNameValueVector.get_1(jtemp12)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (propertyNameValueVector.size_0() > 1):
                var jtemp14 = index2
                index2 = J.jint(index2 + 1)
                var propertyValue = propertyNameValueVector.get_1(jtemp14)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("\nProperty Name: ") + J.jstrs(propertyName))) + J.jstrs("\nProperty Value: "))) + J.jstrs(propertyValue)), self, "generatePackagePropertiesHashMap()")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                packagePropertiesHashMap.put_2(propertyName, propertyValue)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                packagePropertiesHashMap.put_2(propertyName, StringUtil.getInstance_0().EMPTY_STRING)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return packagePropertiesHashMap

