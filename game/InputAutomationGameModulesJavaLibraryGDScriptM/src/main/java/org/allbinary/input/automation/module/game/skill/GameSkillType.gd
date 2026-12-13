# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.skill
class_name GameSkillType
extends JObject

const jinterfaces_GameSkillType = " "
const jclassname_GameSkillType = "org.allbinary.input.automation.module.game.skill.GameSkillType"
var SPELL_GAME_SKILL_TYPE = "SpellGameSkillType: "
var name = null
static var MANA = null
static func jget_MANA():
    jclinit_GameSkillType()
    return MANA
static func jset_MANA(value):
    jclinit_GameSkillType()
    MANA = value
    return value
static var REPLENISH = null
static func jget_REPLENISH():
    jclinit_GameSkillType()
    return REPLENISH
static func jset_REPLENISH(value):
    jclinit_GameSkillType()
    REPLENISH = value
    return value
static var TIMED = null
static func jget_TIMED():
    jclinit_GameSkillType()
    return TIMED
static func jset_TIMED(value):
    jclinit_GameSkillType()
    TIMED = value
    return value
static var ATTACK = null
static func jget_ATTACK():
    jclinit_GameSkillType()
    return ATTACK
static func jset_ATTACK(value):
    jclinit_GameSkillType()
    ATTACK = value
    return value
static var TRANSPORT = null
static func jget_TRANSPORT():
    jclinit_GameSkillType()
    return TRANSPORT
static func jset_TRANSPORT(value):
    jclinit_GameSkillType()
    TRANSPORT = value
    return value

static var jclinitstate_GameSkillType = false
static func jclinit_GameSkillType():
    if jclinitstate_GameSkillType:
        return
    jclinitstate_GameSkillType = true
    MANA = GameSkillType.new().jinit_GameSkillType_1("Mana")
    REPLENISH = GameSkillType.new().jinit_GameSkillType_1("Replenish")
    TIMED = GameSkillType.new().jinit_GameSkillType_1("Timed")
    ATTACK = GameSkillType.new().jinit_GameSkillType_1("Attack")
    TRANSPORT = GameSkillType.new().jinit_GameSkillType_1("Transport")

func jfields_GameSkillType():
    return self

func jinit_GameSkillType_1(name):
    jclinit_GameSkillType()
    super.jinit_JObject_0()
    self.jfields_GameSkillType()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func setName_1(name):
    self.name = name

func toString_0():
    return (J.jstrs(self.SPELL_GAME_SKILL_TYPE) + J.jstrs(getName_0()))

