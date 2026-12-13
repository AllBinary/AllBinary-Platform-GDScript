# Generated Code Do Not Modify
# package tags.generic.inventory
class_name InventoryTag
extends StoreValidationTransformTag

const jinterfaces_InventoryTag = " "
const jclassname_InventoryTag = "tags.generic.inventory.InventoryTag"
var logUtil = null

func jfields_InventoryTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InventoryTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_InventoryTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func search_0():
    while true:
        var anyType = InventoryHelperFactory.new().jinit_InventoryHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("search", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.pageContext.getOut_0().print_1(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to search Inventory by keyword"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "search()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            self.pageContext.getOut_0().print_1((J.jstrs(error) + J.jstrs("<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.pageContext.getOut_0().print_1((J.jstrs((J.jstrs("Exception: ") + J.jstr(e))) + J.jstrs("<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e2 = JThrowable.take()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LICENSINGERROR):
                self.logUtil.put_4("Exception in Exception Handling", self, "search()", e)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func viewSummary_0():
    while true:
        var anyType = InventoryHelperFactory.new().jinit_InventoryHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("viewSummary", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.pageContext.getOut_0().print_1(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to View Summary"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "viewSummary()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            self.pageContext.getOut_0().print_1((J.jstrs(error) + J.jstrs("<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.pageContext.getOut_0().print_1((J.jstrs((J.jstrs("Exception: ") + J.jstr(e))) + J.jstrs("<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e2 = JThrowable.take()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LICENSINGERROR):
                self.logUtil.put_4("Exception in Exception Handling", self, "viewSummary())", e)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.SEARCH) == 0):
                setName_1("Basic Search Inventory View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.inventory.AutoSearchValidationInventoryView")
                if JThrowable.any_pending and JThrowable.pending != null: break
                search_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return J.jstaticof(InventoryTag, "EVAL_BODY_INCLUDE")
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEWSUMMARY) == 0):
                setName_1("Basic Inventory View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.inventory.AutoValidationInventoryView")
                if JThrowable.any_pending and JThrowable.pending != null: break
                viewSummary_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return J.jstaticof(InventoryTag, "EVAL_BODY_INCLUDE")
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                setName_1("Basic Inventory View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.inventory.AutoValidationInventoryView")
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN69223 = super.doStartTag_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN69223
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(InventoryTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(InventoryTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

