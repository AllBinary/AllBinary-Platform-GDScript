# Generated Code Do Not Modify
# package admin.taghelpers
class_name StoreFrontsHelper
extends BasicTable

const jinterfaces_StoreFrontsHelper = " "
const jclassname_StoreFrontsHelper = "admin.taghelpers.StoreFrontsHelper"
var logUtil = null
var portion = null
var commonPhoneStrings = null
static var CLASS = "class"
static func jget_CLASS():
    return CLASS
static func jset_CLASS(value):
    CLASS = value
    return value
static var TEXT = "text"
static func jget_TEXT():
    return TEXT
static func jset_TEXT(value):
    TEXT = value
    return value

func jfields_StoreFrontsHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.commonPhoneStrings = CommonPhoneStrings.getInstance_0()
    return self

func jinit_StoreFrontsHelper_2(hashMap, pageContext):
    super.jinit_BasicTable_0()
    self.jfields_StoreFrontsHelper()
    self.portion = Portion.new().jinit_Portion_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func drop_0():
    while true:
        var success = StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().dropTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, self.commonStrings.DROP)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to drop storefronts table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func create_0():
    while true:
        var success = StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().createTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "create()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to create new storefronts table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "create()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func restore_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().restoreTable_2(StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0(), self.portion)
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
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "restore()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func backup_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().backupTable_1(StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "backup()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to make backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backup()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func generateSelect_0():
    while true:
        var success = CommonSeps.getInstance_0().SPACE
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeNamesVector = StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().getStoreFrontNames_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeSelect = HtmlSelect.new().jinit_HtmlSelect_4(StringUtil.getInstance_0().EMPTY_STRING, self.commonPhoneStrings.ONE, StoreFrontData.getInstance_0().SELECTSTORENAME, StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        storeSelect.addAttribute_2(StoreFrontsHelper.CLASS, StoreFrontsHelper.TEXT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = storeNamesVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var storeName = storeNamesVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                storeSelect.addOption_1(storeName)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        success = (J.jstrs(success) + J.jstr(storeSelect))
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "generateSelect()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to generate storefronts select"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateSelect()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

