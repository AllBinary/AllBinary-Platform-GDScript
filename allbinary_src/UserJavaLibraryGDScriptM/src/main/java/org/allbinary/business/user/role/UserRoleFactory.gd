# Generated Code Do Not Modify
# package org.allbinary.business.user.role
class_name UserRoleFactory
extends JObject

const jinterfaces_UserRoleFactory = " "
const jclassname_UserRoleFactory = "org.allbinary.business.user.role.UserRoleFactory"
var basicUserRoleFactory = null
var INSTALLER = null
var ADMINISTRATOR = null
var CUSTOMER = null
var SUBSCRIBERCUSTOMER = null
var WHOLESALECUSTOMER = null
var STOREMANAGER = null
var PRODUCTMANAGER = null
var CUSTOMERMANAGER = null
var PAYMENTMANAGER = null
var ORDERMANAGER = null
var WEBMANAGER = null
var REVIEWER = null
var SHIPPING = null
var ADJUSTER = null
var WORKFLOWEDITOR = null
var WIZARD = null
var VIEWEDITOR = null
static var instance = null
static func jget_instance():
    jclinit_UserRoleFactory()
    return instance
static func jset_instance(value):
    jclinit_UserRoleFactory()
    instance = value
    return value

static var jclinitstate_UserRoleFactory = false
static func jclinit_UserRoleFactory():
    if jclinitstate_UserRoleFactory:
        return
    jclinitstate_UserRoleFactory = true
    instance = UserRoleFactory.new().jinit_UserRoleFactory_0()

func jfields_UserRoleFactory():
    self.basicUserRoleFactory = BasicUserRoleFactory.getInstance_0()
    self.INSTALLER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.INSTALLER, null)
    self.ADMINISTRATOR = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.ADMINISTRATOR, AdminUserFactory.new().jinit_AdminUserFactory_0())
    self.CUSTOMER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.CUSTOMER, UserFactory.new().jinit_UserFactory_0())
    self.SUBSCRIBERCUSTOMER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.SUBSCRIBERCUSTOMER, SubscriberUserFactory.new().jinit_SubscriberUserFactory_0())
    self.WHOLESALECUSTOMER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.WHOLESALECUSTOMER, WholesaleUserFactory.new().jinit_WholesaleUserFactory_0())
    self.STOREMANAGER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.STOREMANAGER, StoreAdminUserFactory.new().jinit_StoreAdminUserFactory_0())
    self.PRODUCTMANAGER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.PRODUCTMANAGER, ProductStoreAdminUserFactory.new().jinit_ProductStoreAdminUserFactory_0())
    self.CUSTOMERMANAGER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.CUSTOMERMANAGER, CustomerStoreAdminUserFactory.new().jinit_CustomerStoreAdminUserFactory_0())
    self.PAYMENTMANAGER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.PAYMENTMANAGER, PaymentStoreAdminUserFactory.new().jinit_PaymentStoreAdminUserFactory_0())
    self.ORDERMANAGER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.ORDERMANAGER, OrderStoreAdminUserFactory.new().jinit_OrderStoreAdminUserFactory_0())
    self.WEBMANAGER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.WEBMANAGER, WebStoreAdminUserFactory.new().jinit_WebStoreAdminUserFactory_0())
    self.REVIEWER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.REVIEWER, ReviewOrderStoreAdminUserFactory.new().jinit_ReviewOrderStoreAdminUserFactory_0())
    self.SHIPPING = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.SHIPPING, ShipOrderStoreAdminUserFactory.new().jinit_ShipOrderStoreAdminUserFactory_0())
    self.ADJUSTER = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.ADJUSTER, AdjustOrderStoreAdminUserFactory.new().jinit_AdjustOrderStoreAdminUserFactory_0())
    self.WORKFLOWEDITOR = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.WORKFLOWEDITOR, WorkflowEditorWebStoreAdminUserFactory.new().jinit_WorkflowEditorWebStoreAdminUserFactory_0())
    self.WIZARD = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.WIZARD, WizardWebStoreAdminUserFactory.new().jinit_WizardWebStoreAdminUserFactory_0())
    self.VIEWEDITOR = UserRoleB.new().jinit_UserRoleB_2(self.basicUserRoleFactory.VIEWEDITOR, ViewEditorWebStoreAdminUserFactory.new().jinit_ViewEditorWebStoreAdminUserFactory_0())
    return self

func jinit_UserRoleFactory_0():
    jclinit_UserRoleFactory()
    super.jinit_JObject_0()
    self.jfields_UserRoleFactory()
    return self

static func getInstance_0():
    jclinit_UserRoleFactory()
    return UserRoleFactory.instance

