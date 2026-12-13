# Generated Code Do Not Modify
# package admin.taghelpers
class_name UserHelper
extends Table

const jinterfaces_UserHelper = " "
const jclassname_UserHelper = "admin.taghelpers.UserHelper"
var logUtil = null
var hashMap = null
var pageContext = null
var request = null
var path = null
var portion = null

func jfields_UserHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UserHelper_2(hashMap, pageContext):
    super.jinit_Table_0()
    self.jfields_UserHelper()
    self.hashMap = hashMap
    self.pageContext = pageContext
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.path = (J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.portion = Portion.new().jinit_Portion_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func delete_0():
    while true:
        var requestHashMap = RequestParams.new().jinit_RequestParams_1(self.request).toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var userName = UserName.new().jinit_UserName_1(requestHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        UserEntityFactory.getInstance_0().deleteWhere_2(UserData.USERNAME, userName.get_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Successfully Removed the user with ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(UserData.USERNAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("=")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(userName.get_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(" from to the user table")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "delete()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = (J.jstrs((J.jstrs("Failed to remove user with ") + J.jstr(UserData.USERNAME))) + J.jstrs(" from User table"))
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func insert_0():
    while true:
        var userInterface = NewUserFactory.getInstance_2(self.request, self.hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var enable = self.hashMap.get_1(EntryData.getInstance_0().ENABLE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isEmpty_1(enable)):
            userInterface.setEnable_1(enable)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var values = userInterface.toVector_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        UserEntityFactory.getInstance_0().insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "New User Successfully added to the Users Table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "add()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add User"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "add()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        var user = NewUserFactory.getInstance_2(self.request, self.hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var values = user.toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        UserEntityFactory.getInstance_0().update_2(user.getUserName_0(), values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "New User Successfully added to the Users Table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add User"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func drop_0():
    while true:
        var success = UserEntityFactory.getInstance_0().dropTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            self.logUtil.putF_3(success, self, self.commonStrings.DROP)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to drop user table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func create_0():
    while true:
        var success = UserEntityFactory.getInstance_0().createTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            self.logUtil.putF_3(success, self, "create()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to create user table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "create()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func restore_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().restoreTable_2(UserEntityFactory.getInstance_0(), self.portion)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "restore()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to restore backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "restore()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func backup_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().backupTable_1(UserEntityFactory.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            self.logUtil.putF_3(success, self, "backup()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to make backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backup()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

