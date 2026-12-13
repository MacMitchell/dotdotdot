class_name Constants extends Node

const LEVEL_GROUP:String = "LEVEL"
const BASE_GROUP:String = "BASE"
const TARGETABLE_FRIENDS:String = "TARGETABLE_FRIENDS"
const PLAYER_GROUP: String = "PLAYER"
const ENEMY_GROUP:String ="ENEMY"
const TARGETABLE_ENEMY:String = "TARGETABKE_ENEMY"
const OBSTICALE_GROUP:String = "OBSTICALE"
const WEAPON_GROUP:String = "WEAPON_GROUP"
const HURT_BOX_GROUP:String = "HURT_BOX_GROUP"

#if this this group, the node is guranteed to have _health and max_health
const HAS_ENTITY_BASICS:String ="HAS_ENTITY_BASICS"

const ABILITY_SLOT_MAIN:int = -1;
const ABILITY_SLOT_0:int = 0;
const ABILITY_SLOT_1:int = 1;
const ABILITY_SLOT_2:int = 2;

const INTERACTABLE_GROUP:String = "INTERACTABLE"
enum TEAMS{
	PLAYER,
	ENEMY,
	EVERYONE
}

# TEST THESE PLEASE 
static var HIT_BOX_MASKS:Dictionary ={
	TEAMS.PLAYER:4, #if on player team, hit the enemy
	TEAMS.ENEMY:3 #if on enemy team, hit the player
}

# TEST THESE PLEASE 
static var HIT_BOX_LAYERS:Dictionary ={
	TEAMS.PLAYER:6, #if on player team, hit the enemy
	TEAMS.ENEMY:5 #if on enemy team, hit the player
}

static var MY_HIT_BOX_LAYER:Dictionary ={
	TEAMS.PLAYER:3, #if on player team, have the play hitbox
	TEAMS.ENEMY:4 #if on enemy team, have enemy hitbox
}

static var MY_HIT_BOX_MASK:Dictionary ={
	TEAMS.PLAYER:5, #if on player team, have the play hitbox
	TEAMS.ENEMY:6 #if on enemy team, have enemy hitbox
}
static var OTHER_TEAM_DELETE_BOX:Dictionary = {
	TEAMS.PLAYER: 8, #if on player team, delete when encountering enemy
	TEAMS.ENEMY: 7 #if on enemey team, delete when encountering player
}



#Artifact stuff
enum Artifact_Types {
	follower,
	weapon_buff
}

enum Artifact_rarity{
	common,
	uncommon,
	rare,
	mythic,
	godly
}

static var Artifact_rarity_ratios:Dictionary = {
	Artifact_rarity.godly: 1, #this will ALWAYS BE 1. the other artifacts are relative to this
	Artifact_rarity.mythic: 2, #this is twice as likely as godly
	Artifact_rarity.rare: 5,
	Artifact_rarity.uncommon: 7,
	Artifact_rarity.common:10
}
