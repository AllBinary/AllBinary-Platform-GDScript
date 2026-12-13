# Generated Code Do Not Modify
# package views.admin.orderhistory
class_name DateRangeOrderHistoryView
extends HttpStoreComponentView

const jinterfaces_DateRangeOrderHistoryView = " ValidationComponentInterface DomNodeInterface "
const jclassname_DateRangeOrderHistoryView = "views.admin.orderhistory.DateRangeOrderHistoryView"
var logUtil = null
var VIEWALLORDERS = "View All"
var VIEWORDERSINLASTHOUR = "Last Hour"
var VIEWORDERSINLASTDAY = "Last Day"
var VIEWORDERSINLASTWEEK = "Last Week"
var VIEWORDERSINLAST30DAYS = "30 Days"
var request = null
var shipped = null
var partiallyShipped = null
var processing = null
var preprocessing = null
var cancelled = null
var dateType = null
var toDate = null
var fromDate = null
var fromYear = null
var fromMonth = null
var fromDay = null
var fromHour = null
var toYear = null
var toMonth = null
var toDay = null
var toHour = null
var command = null
var ON = "on"
var MAXLEN = 15

func jfields_DateRangeOrderHistoryView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_DateRangeOrderHistoryView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_DateRangeOrderHistoryView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.dateType = self.request.getParameter_1(OrderHistoryData.DATETYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.preprocessing = self.request.getParameter_1(OrderHistoryData.PREPROCESSINGNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shipped = self.request.getParameter_1(OrderHistoryData.SHIPPEDNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.partiallyShipped = self.request.getParameter_1(OrderHistoryData.PARTIALLYSHIPPEDNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processing = self.request.getParameter_1(OrderHistoryData.PROCESSINGNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cancelled = self.request.getParameter_1(OrderHistoryData.CANCELLEDNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fromYear = self.request.getParameter_1(OrderHistoryData.FROMYEAR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fromMonth = self.request.getParameter_1(OrderHistoryData.FROMMONTH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fromDay = self.request.getParameter_1(OrderHistoryData.FROMDAY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fromHour = self.request.getParameter_1(OrderHistoryData.FROMHOUR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toYear = self.request.getParameter_1(OrderHistoryData.TOYEAR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toMonth = self.request.getParameter_1(OrderHistoryData.TOMONTH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toDay = self.request.getParameter_1(OrderHistoryData.TODAY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toHour = self.request.getParameter_1(OrderHistoryData.TOHOUR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.command = self.request.getParameter_1(GLOBALS2.ADMINCOMMAND)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69981 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69981
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toXmlNode_1(document):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Attempt to View orders in (fromDate=")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.fromDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(",toDate=")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.toDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(") and status")
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "view")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var node = document.createElement_1(OrderData.ORDERS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.preprocessing != null) and (J.s_compareTo_1(self.preprocessing, self.ON) == 0)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Adding Preprocessing Orders", self, "toXmlNode")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderHistoryVector = OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.PREPROCESSING, self.fromDate, self.toDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = orderHistoryVector.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    var orderHistory = orderHistoryVector.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    node.appendChild_1(orderHistory.toXmlNode_1(document))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.shipped != null) and (J.s_compareTo_1(self.shipped, self.ON) == 0)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Adding Shipped Orders", self, "toXmlNode")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderHistoryVector = OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.SHIPPED, self.fromDate, self.toDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = orderHistoryVector.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    var orderHistory = orderHistoryVector.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    node.appendChild_1(orderHistory.toXmlNode_1(document))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.partiallyShipped != null) and (J.s_compareTo_1(self.partiallyShipped, self.ON) == 0)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Adding Partially Shipped Orders", self, "toDomNode")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderHistoryVector = OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.PARTIALLYSHIPPED, self.fromDate, self.toDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = orderHistoryVector.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    var orderHistory = orderHistoryVector.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    node.appendChild_1(orderHistory.toXmlNode_1(document))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.processing != null) and (J.s_compareTo_1(self.processing, self.ON) == 0)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Adding Processing Orders", self, "toXmlNode")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderHistoryVector = OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.PROCESSING, self.fromDate, self.toDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = orderHistoryVector.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    var orderHistory = orderHistoryVector.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    node.appendChild_1(orderHistory.toXmlNode_1(document))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.cancelled != null) and (J.s_compareTo_1(self.cancelled, self.ON) == 0)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3("Adding Cancelled Orders", self, "view")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderHistoryVector = OrderHistoryEntityFactory.getInstance_0().getOrders_3(OrderHistoryData.CANCELLED, self.fromDate, self.toDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = orderHistoryVector.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    var orderHistory = orderHistoryVector.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    node.appendChild_1(orderHistory.toXmlNode_1(document))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.PREPROCESSINGNAME, OrderHistoryData.PREPROCESSING))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.PROCESSINGNAME, OrderHistoryData.PROCESSING))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.CANCELLEDNAME, OrderHistoryData.CANCELLED))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.PARTIALLYSHIPPEDNAME, OrderHistoryData.PARTIALLYSHIPPED))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, OrderHistoryData.SHIPPEDNAME, OrderHistoryData.SHIPPED))
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, GLOBALS2.VIEWNAME, GLOBALS2.VIEW))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isValid_0():
    while true:
        var isValid = true
        if ((self.dateType == null) or (((J.s_compareTo_1(self.dateType, OrderHistoryData.TYPELONG) != 0) and (J.s_compareTo_1(self.dateType, OrderHistoryData.TYPECAESAR) != 0)))):
            isValid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.dateType != null):
            if (J.s_compareTo_1(self.dateType, OrderHistoryData.TYPELONG) == 0):
                var calendar = Calendar.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var currentTime = calendar.getTimeInMillis_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var rangeDate = StringUtil.getInstance_0().EMPTY_STRING
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.s_compareTo_1(self.command, self.VIEWORDERSINLASTHOUR) == 0):
                    var oneHour = ((60 * 60) * 1000)
                    rangeDate = J.d_toString_0(oneHour)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.s_compareTo_1(self.command, self.VIEWORDERSINLASTDAY) == 0):
                    var oneDay = (((24 * 60) * 60) * 1000)
                    rangeDate = J.d_toString_0(oneDay)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.s_compareTo_1(self.command, self.VIEWORDERSINLASTWEEK) == 0):
                    var oneWeek = ((((7 * 24) * 60) * 60) * 1000)
                    rangeDate = J.d_toString_0(oneWeek)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.s_compareTo_1(self.command, self.VIEWORDERSINLAST30DAYS) == 0):
                    var thirtyDays = ((((30 * 24) * 60) * 60) * 1000)
                    rangeDate = J.d_toString_0(thirtyDays)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.s_compareTo_1(self.command, self.VIEWALLORDERS) == 0):
                    rangeDate = J.d_toString_0(currentTime)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var rangeDateLong = J.d_longValue_0(rangeDate)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.fromDate = J.d_toString_0((currentTime - rangeDateLong))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var time = J.jnewstring(J.d_toString_0(currentTime))
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.toDate = time
            elif (J.s_compareTo_1(self.dateType, OrderHistoryData.TYPECAESAR) == 0):
                var calendar = Calendar.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                TimeUtil.getInstance_0().setCalendar_5(calendar, self.fromYear, self.fromMonth, self.fromDay, self.fromHour)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.fromDate = J.d_toString_0(calendar.getTimeInMillis_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                TimeUtil.getInstance_0().setCalendar_5(calendar, self.toYear, self.toMonth, self.toDay, self.toHour)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.toDate = J.d_toString_0(calendar.getTimeInMillis_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (StringValidationUtil.getInstance_0().isEmpty_1(self.toDate) or (J.s_length_0(self.toDate) > self.MAXLEN)):
                isValid = false
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (StringValidationUtil.getInstance_0().isEmpty_1(self.fromDate) or (J.s_length_0(self.fromDate) > self.MAXLEN)):
                isValid = false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Attempt to View orders in (fromDate=")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.fromDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(",toDate=")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.toDate)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(")")
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return isValid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.put_4("Exception in validation", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    while true:
        var result = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.dateType == null) or (((J.s_compareTo_1(self.dateType, OrderHistoryData.TYPELONG) != 0) and (J.s_compareTo_1(self.dateType, OrderHistoryData.TYPECAESAR) != 0)))):
            result.append_1("DATETYPE not recognized")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StringValidationUtil.getInstance_0().isEmpty_1(self.toDate) or (J.s_length_0(self.toDate) > self.MAXLEN)):
            result.append_1("Invalid To Date")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (StringValidationUtil.getInstance_0().isEmpty_1(self.fromDate) or (J.s_length_0(self.fromDate) > self.MAXLEN)):
            result.append_1("Invalid From Date")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN76912 = J.d_toString_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN76912
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Getting Validation Info"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

