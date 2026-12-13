# Generated Code Do Not Modify
# package org.allbinary.data.tables.user
class_name UserEntity
extends AbSqlBean

const jinterfaces_UserEntity = " UserEntityInterface "
const jclassname_UserEntity = "org.allbinary.data.tables.user.UserEntity"
var logUtil = null
var tableName = "user"
var COMMAND_SUCCESS_FOR_USER = "Command Success for user: "
var PASSWORD_LABEL = " Password: "
var EQUALS = "=="
var COMMAND_SUCCESS_BUT_LOGIN_FAILED = "Command Success but login failed for user: "
var INVALID_PASSWORD_LABEL = " Password: \n\""
var NOT_EQUAL = "\"!=\""
var END_QUOTES = null

func jfields_UserEntity():
    self.logUtil = LogUtil.getInstance_0()
    self.END_QUOTES = CommonSeps.getInstance_0().QUOTE
    return self

func jinit_UserEntity_0():
    super.jinit_AbSqlBean_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_UserEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_1(values):
    while true:
        super.insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, J.jstaticof(UserEntity, "INSERT"))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, J.jstaticof(UserEntity, "INSERT"), e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAdministrators_0():
    return getUsersWithRole_1(UserRoleFactory.getInstance_0().ADMINISTRATOR)

func getStoreManagers_1(storeFrontInterface):
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var usersVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(J.d_toString_0(UserRoleData.NAME), J.d_toString_0(UserRoleFactory.getInstance_0().STOREMANAGER))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(UserData.PERMISSIONS, storeFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var usersHashMapVector = super.getRows_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = usersHashMapVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var userHashMap = usersHashMapVector.get_1(i)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (userHashMap != null):
                usersVector.add_1(User.new().jinit_User_1(userHashMap))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return usersVector

func getCustomers_0():
    return getUsersWithRole_1(UserRoleFactory.getInstance_0().CUSTOMER)

func getUsersWithRole_1(userRole):
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var usersVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(J.d_toString_0(UserRoleData.NAME), J.d_toString_0(userRole))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var usersHashMapVector = super.getRows_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = usersHashMapVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var userHashMap = usersHashMapVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (userHashMap != null):
                usersVector.add_1(User.new().jinit_User_1(userHashMap))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return usersVector

func getUsers_1(storeFrontInterface):
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var usersVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(StoreFrontData.getInstance_0().NAME, storeFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var usersHashMapVector = super.getRows_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = usersHashMapVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var userHashMap = usersHashMapVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (userHashMap != null):
                usersVector.add_1(User.new().jinit_User_1(userHashMap))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return usersVector

func getUser_1(userName):
    var row = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    row.put_2(UserData.USERNAME, userName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var userHashMap = super.getRow_1(row)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (userHashMap != null):
        return CreateUserFactory.getInstance_1(userHashMap)
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func deleteWhere_2(key, value):
    while true:
        super.deleteWhere_2(key, value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(self.commonStrings.SUCCESS, self, "deleteWhere")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "deleteWhere", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func login_2(userName, password):
    while true:
        var isUserNameAndPasswordCorrect = 0
        var result = super.getField_3(UserData.USERNAME, userName, UserData.PASSWORD)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var encryption = super.getField_3(UserData.USERNAME, userName, EntryData.getInstance_0().ENCRYPTION)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((encryption != null) and (J.s_compareTo_1(encryption, self.stringUtil.EMPTY_STRING) != 0)):
            isUserNameAndPasswordCorrect = J.s_compareTo_1(result, SuperCrypt.new().jinit_SuperCrypt_1(J.d_intValue_0(encryption)).encrypt_1(password))
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3((J.jstrs((J.jstrs("Command Success but login failed for user: ") + J.jstrs(userName))) + J.jstrs(" because user did not exist")), self, "login")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return GLOBALS2.LOGINFAILED
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (isUserNameAndPasswordCorrect == 0):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.COMMAND_SUCCESS_FOR_USER)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(userName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.PASSWORD_LABEL)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(password)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.EQUALS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(result)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "login")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return GLOBALS2.LOGINSUCCESS
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.COMMAND_SUCCESS_BUT_LOGIN_FAILED)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(userName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.INVALID_PASSWORD_LABEL)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(SuperCrypt.new().jinit_SuperCrypt_1(J.d_intValue_0(encryption)).encrypt_1(password))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.NOT_EQUAL)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(result)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.END_QUOTES)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "login")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return GLOBALS2.LOGINFAILED
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "login", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_2(userName, updatedValues):
    super.updateWhere_3(UserData.USERNAME, userName, updatedValues)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dropTables_0():
    return super.dropTable_0()

func createTableStatement_0():
    var entryData = EntryData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sqlStrings.CREATE_TABLE).append_1(self.tableName).append_1(self.sqlStrings.START).append_1(UserData.USERNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.PREFIXNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.FIRSTNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.LASTNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.MIDDLENAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.SUFFIXNAME).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.COMPANY).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.POSITIONATCOMPANY).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.MAINEMAIL).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.SECONDARYEMAIL).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.HOMEPHONE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.CELLPHONE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.WORKPHONE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.OTHERCONTACT).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.ELECTRONICDEVICE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.FAX).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(J.d_toString_0(UserRoleData.NAME)).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(UserData.CONFIGURATION).append_1(self.sqlTypeStrings.BLOB_NOT_NULL).append_1(UserData.PERMISSIONS).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(entryData.ENCRYPTION).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(UserData.SECRET).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(UserData.PASSWORD).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(entryData.ENABLE).append_1(self.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(entryData.TIMECREATED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(entryData.LASTMODIFIED).append_1(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.sqlStrings.PRIMARY_KEY).append_1(UserData.USERNAME).append_1(self.sqlStrings.END)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func createTable_0():
    return super.createTable_1(createTableStatement_0())

func dropTable_0():
    return super.dropTable_0()

