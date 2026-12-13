# Generated Code Do Not Modify
# package org.allbinary.business.user.address
class_name StreetAddress
extends JObject

const jinterfaces_StreetAddress = " "
const jclassname_StreetAddress = "org.allbinary.business.user.address.StreetAddress"
var logUtil = null
var id = null
var name = null
var street = null
var city = null
var state = null
var code = null
var country = null
var isDefault = false

func jfields_StreetAddress():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StreetAddress_0():
    super.jinit_JObject_0()
    self.jfields_StreetAddress()
    pass
    return self

func jinit_StreetAddress_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_StreetAddress()
    var nameNode = DomSearchHelper.getNode_2(StreetAddressData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = DomNodeHelper.getTextNodeValue_1(nameNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var streetNode = DomSearchHelper.getNode_2(StreetAddressData.STREET, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.street = DomNodeHelper.getTextNodeValue_1(streetNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var cityNode = DomSearchHelper.getNode_2(StreetAddressData.CITY, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.city = DomNodeHelper.getTextNodeValue_1(cityNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stateNode = DomSearchHelper.getNode_2(StreetAddressData.STATE, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.state = DomNodeHelper.getTextNodeValue_1(stateNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var codeNode = DomSearchHelper.getNode_2(StreetAddressData.CODE, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.code = DomNodeHelper.getTextNodeValue_1(codeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var countryNode = DomSearchHelper.getNode_2(StreetAddressData.COUNTRY, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.country = DomNodeHelper.getTextNodeValue_1(countryNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StreetAddress_1_StreetAddress(streetAddress):
    super.jinit_JObject_0()
    self.jfields_StreetAddress()
    self.id = streetAddress.getId_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = streetAddress.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.street = streetAddress.getStreet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.city = streetAddress.getCity_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.state = streetAddress.getState_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.code = streetAddress.getCode_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.country = streetAddress.getCountry_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isDefault = streetAddress.isDefault_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StreetAddress_1_HttpServletRequest(request):
    super.jinit_JObject_0()
    self.jfields_StreetAddress()
    setId_1(request.getParameter_1(StreetAddressData.ID))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setName_1(request.getParameter_1(StreetAddressData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setStreet_1(request.getParameter_1(StreetAddressData.STREET))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setCity_1(request.getParameter_1(StreetAddressData.CITY))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setState_1(request.getParameter_1(StreetAddressData.STATE))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setCode_1(request.getParameter_1(StreetAddressData.CODE))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setCountry_1(request.getParameter_1(StreetAddressData.COUNTRY))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StreetAddress_6(name, street, city, state, code, country):
    super.jinit_JObject_0()
    self.jfields_StreetAddress()
    self.name = name
    self.street = street
    self.city = city
    self.state = state
    self.code = code
    self.country = country
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StreetAddress_1_HashMap(address):
    super.jinit_JObject_0()
    self.jfields_StreetAddress()
    self.id = address.get_1(StreetAddressData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = address.get_1(StreetAddressData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.street = address.get_1(StreetAddressData.STREET)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.city = address.get_1(StreetAddressData.CITY)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.state = address.get_1(StreetAddressData.STATE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.code = address.get_1(StreetAddressData.CODE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.country = address.get_1(StreetAddressData.COUNTRY)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var def = address.get_1(StreetAddressData.DEFAULT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if ((def != null) and (J.s_compareTo_1(def, StreetAddressData.DEFAULT) == 0)):
        self.isDefault = true
    else:
        self.isDefault = false
    if JThrowable.any_pending and JThrowable.pending != null: return self
    log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func log_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
        self.logUtil.putF_3((J.jstrs("Created Address: \n") + J.jstr(toHashMap_0())), self, "log")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setId_1(id):
    self.id = id

func setName_1(name):
    self.name = name

func setStreet_1(value):
    self.street = value

func setCity_1(value):
    self.city = value

func setState_1(value):
    self.state = value

func setCode_1(value):
    self.code = value

func setCountry_1(value):
    self.country = value

func getName_0():
    return self.name

func getStreet_0():
    return self.street

func getCity_0():
    return self.city

func getState_0():
    return self.state

func getCode_0():
    return self.code

func getCountry_0():
    return self.country

func getId_0():
    return self.id

func isDefault_0():
    return self.isDefault

func isEmpty_0():
    var EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((((((((((((getName_0() == null) and (J.s_compareTo_1(getName_0(), EMPTY_STRING) == 0)) and (getStreet_0() == null)) and (J.s_compareTo_1(getStreet_0(), EMPTY_STRING) == 0)) and (getCity_0() == null)) and (J.s_compareTo_1(getCity_0(), EMPTY_STRING) == 0)) and (getState_0() == null)) and (J.s_compareTo_1(getState_0(), EMPTY_STRING) == 0)) and (getCode_0() == null)) and (J.s_compareTo_1(getCode_0(), EMPTY_STRING) == 0)) and (getCountry_0() == null)) and (J.s_compareTo_1(getCountry_0(), EMPTY_STRING) == 0)):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

func isValid_0():
    var EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((((((((((((getName_0() == null) or (J.s_compareTo_1(getName_0(), EMPTY_STRING) == 0)) or (getStreet_0() == null)) or (J.s_compareTo_1(getStreet_0(), EMPTY_STRING) == 0)) or (getCity_0() == null)) or (J.s_compareTo_1(getCity_0(), EMPTY_STRING) == 0)) or (getState_0() == null)) or (J.s_compareTo_1(getState_0(), EMPTY_STRING) == 0)) or (getCode_0() == null)) or (J.s_compareTo_1(getCode_0(), EMPTY_STRING) == 0)) or (getCountry_0() == null)) or (J.s_compareTo_1(getCountry_0(), EMPTY_STRING) == 0)):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func validationInfo_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Address Failed To Validate - All fields must contain data.<br></br>")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(getName_0(), StreetAddressData.MIN, StreetAddressData.MAX)):
        stringBuffer.append_1("Please enter a valid name")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("<br></br>")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(getStreet_0(), StreetAddressData.MIN, StreetAddressData.MAX)):
        stringBuffer.append_1("Please enter a valid street")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("<br></br>")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(getCity_0(), StreetAddressData.MIN, StreetAddressData.MAX)):
        stringBuffer.append_1("Please enter a valid city")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("<br></br>")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(getState_0(), StreetAddressData.MIN, StreetAddressData.MAX)):
        stringBuffer.append_1("Please enter a valid state")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("<br></br>")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(getCode_0(), StreetAddressData.MIN, StreetAddressData.MAX)):
        stringBuffer.append_1("Please enter a valid zipcode")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("<br></br>")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isValidRequired_3(getCountry_0(), StreetAddressData.MIN, StreetAddressData.MAX)):
        stringBuffer.append_1("Please enter a valid country")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("<br></br>")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    while true:
        var node = document.createElement_1(StreetAddressData.FORM)
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(toXmlNode_1(document))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "toValidationInfoNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StreetAddressData.ID, self.id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StreetAddressData.NAME, self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StreetAddressData.STREET, self.street)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StreetAddressData.CITY, self.city)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StreetAddressData.STATE, self.state)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StreetAddressData.CODE, self.code)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StreetAddressData.COUNTRY, self.country)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySet = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keyArray = keySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(keyArray)
    var node = document.createElement_1(StreetAddressData.ADDRESS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var name = keyArray[i]
            var value = stringUtil.getNonNull_1(hashMap.get_1(name))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, name, value))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

