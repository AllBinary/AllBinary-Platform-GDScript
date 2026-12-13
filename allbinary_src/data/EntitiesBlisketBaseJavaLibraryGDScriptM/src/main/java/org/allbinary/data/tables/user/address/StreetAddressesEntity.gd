# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address
class_name StreetAddressesEntity
extends AbSqlBean

const jinterfaces_StreetAddressesEntity = " StreetAddressesEntityInterface "
const jclassname_StreetAddressesEntity = "org.allbinary.data.tables.user.address.StreetAddressesEntity"
var logUtil = null
var userName = null

func jfields_StreetAddressesEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StreetAddressesEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_StreetAddressesEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_StreetAddressesEntity_1(userName):
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_StreetAddressesEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userName = userName
    return self

func remove_1(index):
    while true:
        var whereHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(UserData.USERNAME, self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereHashMap.put_2(StreetAddressData.ID, J.d_toString_0(index))
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.deleteWhere_1(whereHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "remove")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "remove", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func add_1(address):
    add_2(address, TableDataFactory.getInstance_0().INTEGER_MAX_VALUE_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

func add_2(address, index):
    while true:
        var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(address.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(address.getStreet_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(address.getCity_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(address.getState_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(address.getCode_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(address.getCountry_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setDefault_1(getLastId_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "add")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "add", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1(address):
    while true:
        var addressHashMap = address.toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var whereKeyValuePairs = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyValuePairs.put_2(StreetAddressData.ID, address.getId_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyValuePairs.put_2(UserData.USERNAME, self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.updateWhere_2(whereKeyValuePairs, addressHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setDefault_1(address.getId_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "update")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "add", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getLastId_0():
    return super.getLargestIntegerInColumnWhere_3(StreetAddressData.ID, UserData.USERNAME, self.userName)

func get_0():
    while true:
        var streetAddressVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keyAndValue.put_2(UserData.USERNAME, self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressList = super.getRows_1(keyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = addressList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var addressHashMap = addressList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var streetAddress = StreetAddress.new().jinit_StreetAddress_1(addressHashMap)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (streetAddress != null):
                    streetAddressVector.add_1(streetAddress)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return streetAddressVector
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func get_1(index):
    while true:
        var keyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        keyAndValue.put_2(UserData.USERNAME, self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        keyAndValue.put_2(StreetAddressData.ID, J.d_toString_0(index))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHashMap = super.getRow_1(keyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (addressHashMap != null):
            var jreturnN71033 = StreetAddress.new().jinit_StreetAddress_1(addressHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN71033
        else:
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getDefault_0():
    while true:
        var addressHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var updateKeyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateKeyAndValue.put_2(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateKeyAndValue.put_2(UserData.USERNAME, self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        addressHashMap = super.getRow_1(updateKeyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (addressHashMap != null):
            var streetAddress = StreetAddress.new().jinit_StreetAddress_1(addressHashMap)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "getDefault")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return streetAddress
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3("No Default Address Found", self, "getDefault")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "getDefault", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setDefault_1(value):
    while true:
        var updateKeyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var whereKeyAndValue = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyAndValue.put_2(UserData.USERNAME, self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streetAddress = getDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (streetAddress != null):
            updateKeyAndValue.put_2(StreetAddressData.DEFAULT, StringUtil.getInstance_0().EMPTY_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            whereKeyAndValue.put_2(StreetAddressData.ID, streetAddress.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            super.updateWhere_2(whereKeyAndValue, updateKeyAndValue)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        whereKeyAndValue.put_2(StreetAddressData.ID, value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateKeyAndValue.put_2(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.updateWhere_2(whereKeyAndValue, updateKeyAndValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "setDefault")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "setShippingAddress", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getUserName_0():
    return self.userName

func createTableStatement_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(getTableName_0()).append_1(self.sqlStrings.START).append_1(StreetAddressData.ID).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1(UserData.USERNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(StreetAddressData.DEFAULT).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(StreetAddressData.NAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(StreetAddressData.STREET).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(StreetAddressData.CITY).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(StreetAddressData.STATE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(StreetAddressData.CODE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(StreetAddressData.COUNTRY).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(EntryData.getInstance_0().TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(StreetAddressData.ID).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func drop_0():
    return super.dropTable_0()

func dropTable_0():
    return super.dropTable_0()

