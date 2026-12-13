# Generated Code Do Not Modify
# package admin.tags
class_name TableTag
extends PropertiesTag

const jinterfaces_TableTag = " "
const jclassname_TableTag = "admin.tags.TableTag"
var logUtil = null
var enabled = null
var tagHelperFactoryInterface = null
var tagRequestHelperFactoryInterface = null
var requestObject = null
var current = null
var total = null

func jfields_TableTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TableTag_0():
    super.jinit_PropertiesTag_0()
    self.jfields_TableTag()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setIsSelected_1(enabled):
    self.enabled = enabled

func isEnabled_0():
    if (not StringValidationUtil.getInstance_0().isEmpty_1(self.enabled)):
        if (BooleanUtil.getInstance_0().getFromString_1(self.enabled) or (J.s_compareTo_1(self.enabled, "on") == 0)):
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func setTagHelperFactory_1(tagHelperFactoryInterface):
    self.tagHelperFactoryInterface = tagHelperFactoryInterface

func getTagHelperFactoryInterface_0():
    return self.tagHelperFactoryInterface

func setTagRequestHelperFactory_1(tagHelperFactoryInterface):
    self.tagRequestHelperFactoryInterface = tagHelperFactoryInterface

func getTagRequestHelperFactoryInterface_0():
    return self.tagRequestHelperFactoryInterface

func setCurrent_1(current):
    self.current = current

func getCurrent_0():
    return self.current

func setTotal_1(total):
    self.total = total

func getTotal_0():
    return self.total

func drop_0():
    while true:
        var anyType = getTagHelperFactoryInterface_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("drop", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to drop table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func create_0():
    while true:
        var anyType = getTagHelperFactoryInterface_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("create", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to create table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "create()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func restore_0():
    while true:
        var anyType = getTagHelperFactoryInterface_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("restore", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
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
        var anyType = getTagHelperFactoryInterface_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("backup", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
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

func insert_0():
    while true:
        var helperClass = J.d_getClass_0(self.requestObject)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("insert", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.requestObject, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to insert"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "insert()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    while true:
        var helperClass = J.d_getClass_0(self.requestObject)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2(self.commonStrings.delete, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.requestObject, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to delete"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        var helperClass = J.d_getClass_0(self.requestObject)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("update", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(self.requestObject, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to update"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            var request = self.pageContext.getRequest_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("TableTag Helper: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_getClass_0(getTagHelperFactoryInterface_0()).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" Request URI: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(request.getRequestURI_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getTagRequestHelperFactoryInterface_0() != null):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                self.logUtil.putF_3((J.jstrs("TableTag RequestHelper: ") + J.jstrs(J.d_getClass_0(getTagRequestHelperFactoryInterface_0()).getName_0())), self, self.tagStrings.DO_START_TAG)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                self.logUtil.putF_3("TableTag RequestHelper: null", self, self.tagStrings.DO_START_TAG)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3((J.jstrs("TableTag this.getCommand(): ") + J.jstr(getCommand_0())), self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if isEnabled_0():
            if (getCommand_0() != null):
                if (((((J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0) or (J.d_compareTo_1(getCommand_0(), SqlStrings.getInstance_0().INSERT_INTO) == 0)) or (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0)) or (J.d_compareTo_1(getCommand_0(), self.commonStrings.UPDATE) == 0)) or (J.d_compareTo_1(getCommand_0(), SqlStrings.getInstance_0().UPDATE) == 0)):
                    self.requestObject = getTagRequestHelperFactoryInterface_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if ((J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0) or (J.d_compareTo_1(getCommand_0(), SqlStrings.getInstance_0().INSERT_INTO) == 0)):
                    insert_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                    delete_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif ((J.d_compareTo_1(getCommand_0(), self.commonStrings.UPDATE) == 0) or (J.d_compareTo_1(getCommand_0(), SqlStrings.getInstance_0().UPDATE) == 0)):
                    update_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.d_compareTo_1(getCommand_0(), GLOBALS2.BACKUP) == 0):
                    var output = backup_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(TableTag, "SKIP_BODY")
                elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.RESTORE) == 0):
                    getPropertiesHashMap_0().put_2("current", getCurrent_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    getPropertiesHashMap_0().put_2("total", getTotal_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var output = restore_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(TableTag, "SKIP_BODY")
                elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DROP) == 0):
                    var output = drop_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(TableTag, "SKIP_BODY")
                elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.CREATE) == 0):
                    var output = create_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return J.jstaticof(TableTag, "SKIP_BODY")
                elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0):
                    var output = insert_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                    var output = delete_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.UPDATE) == 0):
                    var output = update_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(TableTag, "EVAL_BODY_INCLUDE")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(TableTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(TableTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

