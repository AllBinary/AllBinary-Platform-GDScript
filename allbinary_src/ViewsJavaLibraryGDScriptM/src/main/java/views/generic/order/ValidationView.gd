# Generated Code Do Not Modify
# package views.generic.order
class_name ValidationView
extends OrderView

const jinterfaces_ValidationView = " ValidationComponentInterface "
const jclassname_ValidationView = "views.generic.order.ValidationView"
var logUtil = null

func jfields_ValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ValidationView_1(transformInfoInterface):
    super.jinit_OrderView_1(transformInfoInterface)
    self.jfields_ValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var valid = true
        if J.jsame(self.order.isIdValid_0(), false):
            return false
        else:
            self.orderHistory = OrderHistoryFactory.getInstance_1(self.order.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((self.orderHistory == null) or J.jsame(self.orderHistory.isValid_0(), false)):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderItems = OrderItemsEntity.new().jinit_OrderItemsEntity_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.basketReview = orderItems.getBasketReview_1(self.order.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((self.basketReview == null) or J.jsame(self.basketReview.isValid_0(), false)):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(self.order.isIdValid_0(), false):
            stringBuffer.append_1(self.order.getIdValidationInfo_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.orderHistory = OrderHistoryFactory.getInstance_1(self.order.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((self.orderHistory == null) or J.jsame(self.orderHistory.isValid_0(), false)):
                stringBuffer.append_1("Order History data error for: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.order.getId_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("<br />")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var orderItems = OrderItemsEntity.new().jinit_OrderItemsEntity_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.basketReview = orderItems.getBasketReview_1(self.order.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (self.basketReview == null):
                stringBuffer.append_1("Order Items data error - does not exist for: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.order.getId_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("<br />")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif J.jsame(self.basketReview.isValid_0(), false):
                stringBuffer.append_1("Order Items data error - not valid for: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.order.getId_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("<br />")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68894 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68894
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

