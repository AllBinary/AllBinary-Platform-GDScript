# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name BasicViewData
extends JObject

const jinterfaces_BasicViewData = " "
const jclassname_BasicViewData = "org.allbinary.logic.visual.transform.info.BasicViewData"
var GENERICDIR = "generic/"
var USERDIR = null
var ADDRESSDIR = null
var BILLINGADDRESSDIR = null
var SHIPPINGADDRESSDIR = null
var COMMERCEDIR = null
var INVENTORYDIR = null
var BASKETDIR = null
var ITEMDIR = null
var MONEYDIR = null
var SHIPPINGDIR = null
var ORDERDIR = null
var ORDEREMAILDIR = null
var ORDERHISTORYDIR = null
var ORDERREVIEWDIR = null
var PAYMENTDIR = null
var GENERATIONDIR = null
var PRODUCTSDIR = null
var IGNOREXMLXSL = null
var REVIEWORDERVIEWXSL = null
var ORDERVIEWXSL = null
var INVENTORYXSL = null
var BASKETXSL = null
var CHECKOUTBASKETXSL = null
var MINIBASKETXSL = null
var BILLINGADDRESSCHANGEFORMXSL = null
var BILLINGADDRESSINPUTFORMXSL = null
var BILLINGADDRESSVIEWXSL = null
var SHIPPINGADDRESSCHANGEFORMXSL = null
var SHIPPINGADDRESSINPUTFORMXSL = null
var SHIPPINGADDRESSVIEWXSL = null
var NEWTAXADDRESSXSL = null
var EDITTAXADDRESSXSL = null
var SHIPPINGMETHODSXSL = null
var ORDERCUSTOMEREMAILVIEWXSL = null
var ORDERMANAGEREMAILVIEWXSL = null
var EDITCUSTOMERXSL = null
var ORDERHISTORYXSL = null
var PAYMENTVIEWXSL = null
var SUMMARYXSL = null
var PAYMENTGATEWAYOPTIONSXSL = null
var MAKEPAYMENTVIEWXSL = null
static var instance = null
static func jget_instance():
    jclinit_BasicViewData()
    return instance
static func jset_instance(value):
    jclinit_BasicViewData()
    instance = value
    return value

static var jclinitstate_BasicViewData = false
static func jclinit_BasicViewData():
    if jclinitstate_BasicViewData:
        return
    jclinitstate_BasicViewData = true
    instance = BasicViewData.new().jinit_BasicViewData_0()

func jfields_BasicViewData():
    self.USERDIR = (J.jstrs(self.GENERICDIR) + J.jstrs("user/"))
    self.ADDRESSDIR = (J.jstrs(self.USERDIR) + J.jstrs("address/"))
    self.BILLINGADDRESSDIR = (J.jstrs(self.ADDRESSDIR) + J.jstrs("billing/"))
    self.SHIPPINGADDRESSDIR = (J.jstrs(self.ADDRESSDIR) + J.jstrs("shipping/"))
    self.COMMERCEDIR = (J.jstrs(self.USERDIR) + J.jstrs("commerce/"))
    self.INVENTORYDIR = (J.jstrs(self.COMMERCEDIR) + J.jstrs("inventory/"))
    self.BASKETDIR = (J.jstrs(self.INVENTORYDIR) + J.jstrs("basket/"))
    self.ITEMDIR = (J.jstrs(self.INVENTORYDIR) + J.jstrs("item/"))
    self.MONEYDIR = (J.jstrs(self.COMMERCEDIR) + J.jstrs("money/"))
    self.SHIPPINGDIR = (J.jstrs(self.COMMERCEDIR) + J.jstrs("shipping/"))
    self.ORDERDIR = (J.jstrs(self.INVENTORYDIR) + J.jstrs("order/"))
    self.ORDEREMAILDIR = (J.jstrs(self.ORDERDIR) + J.jstrs("email/"))
    self.ORDERHISTORYDIR = (J.jstrs(self.ORDERDIR) + J.jstrs("history/"))
    self.ORDERREVIEWDIR = (J.jstrs(self.ORDERDIR) + J.jstrs("review/"))
    self.PAYMENTDIR = (J.jstrs(self.MONEYDIR) + J.jstrs("payment/"))
    self.GENERATIONDIR = (J.jstrs(self.GENERICDIR) + J.jstrs("generation/"))
    self.PRODUCTSDIR = (J.jstrs(self.GENERICDIR) + J.jstrs("products/"))
    self.IGNOREXMLXSL = (J.jstrs(self.GENERICDIR) + J.jstrs("ignoreXmlView.xsl"))
    self.REVIEWORDERVIEWXSL = (J.jstrs(self.ORDERREVIEWDIR) + J.jstrs("reviewOrderView.xsl"))
    self.ORDERVIEWXSL = self.REVIEWORDERVIEWXSL
    self.INVENTORYXSL = (J.jstrs(self.INVENTORYDIR) + J.jstrs("inventory.xsl"))
    self.BASKETXSL = (J.jstrs(self.BASKETDIR) + J.jstrs("basket.xsl"))
    self.CHECKOUTBASKETXSL = (J.jstrs(self.BASKETDIR) + J.jstrs("staticBasket.xsl"))
    self.MINIBASKETXSL = (J.jstrs(self.BASKETDIR) + J.jstrs("miniBasket.xsl"))
    self.BILLINGADDRESSCHANGEFORMXSL = (J.jstrs(self.BILLINGADDRESSDIR) + J.jstrs("billingAddressChangeForm.xsl"))
    self.BILLINGADDRESSINPUTFORMXSL = (J.jstrs(self.BILLINGADDRESSDIR) + J.jstrs("billingAddressInputForm.xsl"))
    self.BILLINGADDRESSVIEWXSL = (J.jstrs(self.BILLINGADDRESSDIR) + J.jstrs("billingAddressView.xsl"))
    self.SHIPPINGADDRESSCHANGEFORMXSL = (J.jstrs(self.SHIPPINGADDRESSDIR) + J.jstrs("shippingAddressChangeForm.xsl"))
    self.SHIPPINGADDRESSINPUTFORMXSL = (J.jstrs(self.SHIPPINGADDRESSDIR) + J.jstrs("shippingAddressInputForm.xsl"))
    self.SHIPPINGADDRESSVIEWXSL = (J.jstrs(self.SHIPPINGADDRESSDIR) + J.jstrs("shippingAddressView.xsl"))
    self.NEWTAXADDRESSXSL = (J.jstrs(self.SHIPPINGADDRESSDIR) + J.jstrs("newTaxAddressView.xsl"))
    self.EDITTAXADDRESSXSL = (J.jstrs(self.SHIPPINGADDRESSDIR) + J.jstrs("editTaxAddressView.xsl"))
    self.SHIPPINGMETHODSXSL = (J.jstrs(self.SHIPPINGDIR) + J.jstrs("shippingMethods.xsl"))
    self.ORDERCUSTOMEREMAILVIEWXSL = (J.jstrs(self.ORDEREMAILDIR) + J.jstrs("orderCustomerEmailView.xsl"))
    self.ORDERMANAGEREMAILVIEWXSL = (J.jstrs(self.ORDEREMAILDIR) + J.jstrs("orderManagerEmailView.xsl"))
    self.EDITCUSTOMERXSL = (J.jstrs(self.USERDIR) + J.jstrs("editCustomerInputForm.xsl"))
    self.ORDERHISTORYXSL = (J.jstrs(self.ORDERHISTORYDIR) + J.jstrs("orderHistory.xsl"))
    self.PAYMENTVIEWXSL = (J.jstrs(self.PAYMENTDIR) + J.jstrs("paymentView.xsl"))
    self.SUMMARYXSL = (J.jstrs(self.ITEMDIR) + J.jstrs("summary/summary.xsl"))
    self.PAYMENTGATEWAYOPTIONSXSL = (J.jstrs(self.PAYMENTDIR) + J.jstrs("paymentGatewayOptions.xsl"))
    self.MAKEPAYMENTVIEWXSL = (J.jstrs((J.jstrs(self.PAYMENTDIR) + J.jstrs("invoice/"))) + J.jstrs("makePayment.xsl"))
    return self

static func getInstance_0():
    jclinit_BasicViewData()
    return BasicViewData.instance

func jinit_BasicViewData_0():
    jclinit_BasicViewData()
    super.jinit_JObject_0()
    self.jfields_BasicViewData()
    pass
    return self

