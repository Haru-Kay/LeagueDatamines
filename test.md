**Just a reminder that PBE changes are not final and subject to change. Some changes, such as bugfixes, may not be able to be viewed. Also, I'm human. I make mistakes from time to time. Credit u/Kay-Haru.**

## Summoner's Rift

### Champions

**Aatrox, Cho'Gath, Dr. Mundo, Nasus, Sett, Trundle, Yorick, Zaahen**

* AD Growth: +0.1
* HP Growth: +5

**Fiora, Gangplank, Gwen, Irelia, Jax, Riven, Tryndamere, Yasuo, Yone**

* AD Growth: +0.3
* MR Growth: +0.1

**Darius**

* P Takedown Bonus AD: 30 (+5/lvl up to level 10, +10/lvl up to 13, +25/lvl) -> 25 (+4/lvl up to level 5, +5/lvl up to 10, +8/lvl to 13, +22/lvl) (+4% bonus Health)
  * Breakdown: 30-75/85-105/130-230 bonus AD -> 25-41/46-66/74-90/112-200 (+4% bonus Health) bonus AD

**Garen**

* E Damage per Tick: 4-16 (+40/43/46/49/52% AD) -> 4-16 (+38/40/42/44/46% AD) (+2.5% bonus Health)

**Illaoi**

* Tentacle Slam Damage: 9-180 (...) -> 9-160 (...) (+3% bonus Health)

**Kai'Sa**

* Rescripted to use the more modern DataValue data structure rather than EffectIndex

**Mordekaiser**

* E Magic Pen: 5.0/7.5/10.0/12.5/15.0% -> 5/9/13/17/21%

**Smolder**

* Hover outline should now be noticeably bigger. I don't believe this has any actual gameplay effect.

**Urgot**

* P AD Ratio: 40/52/64/76/88/100% AD (Levels 1/6/9/11/13/15) -> .../112/124 (Levels 17/19)
  * Additionally scales infinitely by 2% AD for every level past 20
* P Target Health Ratio: 2/3/4/5/6% target's max Health (Levels 1/4/7/10/13) -> .../6.75/7.50/8.0% target's max Health (Levels 15/17/19)

**Volibear**

* R Bonus Health: Now scales with 100% bonus AD.
  * Note: R Rankup Info will not show the correct Bonus Health if any AD is built. Refer to the tooltip for the correct value.

**Zoe**

* W Spells can now be cast during other spell's cast times.
* Minions can drop the new active item Gravescourge.
* Minions can no longer drop Base Smite and Primal Smite (Scorchclaw)
* The following spells are now elligible for Zoe to steal:
  * Gravescourge
  * Blade Waltz
  * Deceive (Clown College)
  * Brass Blast
  * Empyrean Promise
  * Get Jinxed
  * Growth Spurt
  * Poltergeist
  * Surge Field
  * Totentanz

### Items

**Actualizer**

* Removed

**Blade of the Ruined King**

* Lifesteal: 10% -> 12%
* Combine Cost: 725 -> 625
  * Total Cost: 3200 -> 3100
* 3-Hit Passive Slow removed.
* Current Health Damage: 9% || 6% -> 10% || 7%

**Bounty of Worlds**

* GP10: 5 -> 9
* Health and GP10 swapped in stat ordering.

**Catalyst of Aeons**

* 1 Ruby Crystal removed from Build Path.
* Build Path: Ruby Crystal + Sapphire Crystal + 600 Gold
  * Total Cost unchanged.

**Doran's Shield**

* HP: 110 -> 90
* Bonus Regen Duration: 8 seconds -> 6 seconds
* Bonus Regen Amount: 0-40 -> 0-45
  * Ranged: 0-30 -> 0-27
* Melee Only: Regen is reduced to 0-27 when taking AoE or DoT damage.

**Farsight Alteration**

* Passive Vision Bubble Radius: 500 units -> 600 units
* Tooltip now correctly notes it reveals the full 800 unit radius when discovered.

**Fatetaker**

* 40% AS
* 50 Armor
* Build Path: Chain Vest + Recurve Bow + Recurve Bow + 1000 Gold
  * Total Cost: 3200 Gold
  * If this also doesn't get changed to Bow + Vest + Bow and has the same asymmetry as Heartsteel/Warmog's I will explode.
* Spectral Severance: Every 3 On-Hits against the same target within 3.5 seconds strikes at the target's soul, slowing them by 30% for 1 second, dealing 50 (+15 per level after 8) magic damage, and healing you for 20% (+4.17% per level after 8, up to level 14) of the damage.

**Gluttonous Greaves**

* Reworked: Gain 0.6% || 0.4% Omnivamp on Champion takedown, up to 6%.

**Gravescourge**

* 50 AD
* 15 Lethality
* 5% MS
* Build Path: Serrated Dirk + Rectrix + 725 Gold
  * Total Cost: 2500 Gold
* Wraithcaller: Summon 2 Mistwraiths that chase down nearby enemy champions for up to 6s. If they reach an enemy, they will Slow by 35% and reveal them for up to 1-4s, increasing with chase time.
  * Cooldown: 90 seconds
  * Spooky Ghosts reveal have a 400 unit vision bubble and collide with units within 70 units.
* Accursed Demise: On takedown, permanently enhance your Mistwraiths, increasing their Move Speed by 5. Takedown every enemy champion at least once to spawn an additional Mistwraiths.
* Searchables: spooky, ghost, gravesong, graves, ong, twin, shadow, lethality

**Hextech Revolver**

* 40 AP
* 5% Omnivamp
* Build Path: Amp Tome + Amp Tome + 400 Gold
  * Total Cost: 1200 Gold

**Horizon Focus**

* AP: 75 -> 95
* Reveal Radius: 1400 units -> 1000 units
* Reveal Duration: 3 seconds -> 2 seconds
  * I believe this was always the case, but the tooltip now reflects it.

**Kraken Slayer**

* Re-classified as "Anti-Tank" instead of "Sustained Damage"

**Lifebloom Crown**

* 80 AP
* 20 AH
* 10% Omnivamp
* Build Path: Hextech Revolver + Fiendish Codex + 950 Gold
  * Total Cost: 3000
* Boundless Vitality: While above 70% Health, gain an additional 
10-40 Ability Power.
  * AP increases by 5 per level, starting at level 9 and ending at level 14.
* The Spring Court: Overhealing from drain effects spawn Spring Faeries that shield you.
  * You may have up to 1/2/3/4 (Levels 1/9/12/15) faeries, each providing up to 100 shielding.
* Searchables: fae, fairy, butterfly
* Drain Effects:
  * Ahri P
  * Cass E
  * Cho'Gath P
  * Elise P
  * Fidddlesticks W
  * Karma W
  * Morg P
  * Noct P
  * Swain P/R
  * Sylas W
  * Trundle R
  * Vlad Q/W/R
  * Volibear W
  * Zaahen Q/R

**Mikael's Blessing**

* Bonus Mana Regen: 100% -> 150%
* Combine Cost: 900 Gold -> 1100 Gold
  * Total Cost: 2300 Gold -> 2500 Gold
* Had its stat display adjusted:
  * Health/Mana Regen/HSP/Haste -> Health/Haste/Mana Regen/HSP
* Had its shop categories adjusted for some reason.
  * CDR -> Health Regen

**Redemption**

* Had its shop categories adjusted to match Swiftplay's version for some reason.
  * AP/CDR/Haste -> Health/Health Regen

**Riftmaker**

* Reworked
* 70 AP
* 300 Health
* 10% Omnivamp
* Build Path: Haunting Guise + Hextech Revolver + 700 Gold
  * Total Cost: 3200
* Infinity: While in combat with an enemy champion, you gain `Infinity` for 5 seconds (3s for Damage over Time effects). Each second you have `Infinity`, deal an additional 0.7% damage as true damage.
* Void Infusion: Gain 2.5% of your bonus Health as Ability Power.

**Rod of Ages**

* AP per Stack: 3 -> 4
  * Total Bonus AP: 30 -> 40

**Seraph's Embrace**

* Lifeline: 18% maximum Mana -> 50-230 (+15% maximum Mana)

**Serpent's Fang**

* Reworked
* AD: 55 -> 60
* Crack the Shell: Deal 50% || 35% increased damage to shields. You heal for the extra damage dealt.

**Stealth Ward**

* Cooldown: 210-90 seconds -> 180-90 seconds

**Terminus**

* Reworked
* AD: 30 -> 35
* Build Path: Hearthbound Axe + Recurve Bow + Long Sword + 950 Gold
  * Total Cost: 3200 Gold
* Juxtaposition: Alternate between Light and Dark Attacks: 
  * Light Attacks deal 40 physical damage On-Hit and grant 15% || 10% Armor Penetration per hit (up to 30%) for 5 seconds.
  * Dark Attacks deal 40 magic damage On-Hit and grant 15% || 10% Magic Penetration per hit (up to 30%) for 5 seconds.
  * Note: On-Hit damage no longer scales.

**Wit's End**

* Reworked
* 35% AS
* 50 MR
* 200 Health
  * yet another new stat ordering =]
* Build Path: Recurve Bow + Ruby Crystal + Negatron Cloak + 1050 Gold
  * Total Cost: 3000
* Pact of Mania: On-Hit deal 15-45 (up to 45-75) magic damage and grant 7% (up to 15%) bonus Move Speed for 2 seconds, based on your missing Health.

### Runes

**Aftershock**

* "Immobilizing" was properly color coded in the tooltip.

**First Strike**

* Damage Amp: 7% -> 9%
* Bonus Gold: 10 (+50% || 35% of damage) -> 5 (+30% || 20% of damage)

**Second Wind**

* Additionally heal for up to 15 || 10 Health based on missing Health
* Regen Amount: 4% missing Health -> 2.5% missing Health
* Regen Duration: 10 seconds -> 8 seconds

**Time Warp Tonic**

* Health Restored tracker is now properly color coded.

**Titanborn**

* Each second in champion combat, gain 1% Armor and Magic Resist, up to 7 stacks. When you reach max stacks, become `Titanic`.
* Titanic: Gain 15% size. On-Hitting a Champion, unleash a shockwave around them, dealing 3% || 1.5% of your maximum Health as bonus adaptive damage and Slow enemies for 50% || 25% for @MoveSpeedDuration.2@s (Area and Slow Amount scale with player size; 7 seconds cooldown).
  * Champion Combat counts 4s for non-periodic damage, reduced to 2s for periodic damage.
  * Slow Area starts at 350 units. Size scalars are basically always stored script side.

**Kleptomancy**

* After using an ability, each of your next 2 attacks against enemy champions have a chance to find a variety of reward, or just 5 gold if you are unlucky.
  * Note: The loot table is likely viewable in the files, but is heavily obfuscated. As it stands, building a loot table off of empirical data will be your best bet.
* Unique Rare Reward - Master Thief's Calling Card: All items in the shop are discounted by 7% for the rest of the game.

**Kleptomancy Items**

* Looted Oracle's Extract: 
  * Grants 15-40 seconds of True Sight in a 600 unit radius
  * Max: 2
  * Sells for 20 Gold
* Peering Farsight Ward: 
  * No different from base Farsight Alteration
  * Max: 2
  * Sells for 20 Gold
* Pilfered Elixir of Force: 
  * Grants 8-25 Adaptive Force for 45 seconds
  * Max: 5
  * Sells for 32 Gold
* Pilfered Health Potion: 
  * Heals 40 health over 4 seconds
  * Max: 5
  * Sells for 14 Gold
* Pilfered Stealth Ward: 
  * Place a Stealth Ward on the ground that lasts 60-120 seconds
  * Max: 2
  * Sells for 20 Gold
* Travel Size Elixir of Iron
  * Grants 150 Health, 25% Tenacity and 10% size for 45-90s. While active, you leave a path behind that boosts allied champions' Move Speed by 15%
  * Max: 2
  * Sells for 32 Gold
* Travel Size Elixir of Sorcery
  * Grants 25 Ability Power and 7.5 MP5 for 45-90s. While active, damaging a champion or turret deals 15 bonus true damage (5s against champions).
  * Max: 2
  * Sells for 32 Gold
* Travel Size Elixir of Wrath
  * Grants 15 Ability Power and 10% Physical Vamp against champions for 45-90s. Physical Vamp from AoE damage is 33% effective.
  * Max: 2
  * Sells for 32 Gold

### Systems

**Fae Lights**

* Removed

**Quests**

* Top Lane:
  * Earn 0.33 points per second, increased to 1.6 || 1.2 per second while in Top Lane.
  * XP Multiplier: 11% -> 13%
* Mid Lane:
  * Earn 0.33 points per second, increased to 1.5 per second while in Mid Lane.
* Bot Lane: 
  * Earn 0.33 points per second, increased to 1.5 per second while in Bot Lane.
  * Bonus Regular Minion Gold: 2 -> 1
  * Bonus Siege Minion Gold: 2 -> 3
* Jungle:
  * No longer grants bonus MS in the Jungle when completed.

**Smite**

* Scorchclaw Burn: 5% max Health -> 7% max Health
* Gustwalker MS Duration: 1.5 seconds -> 2.25 seconds
* Mosstomper Shielding: 200 (+20 per level after 10) -> 240 (+28 per level after 10)

## ARAM: Mayhem

### Augments

**Blade Waltz**

* Cooldown: 76.5 seconds -> 45 seconds

**Brass Blast**

* Cooldown: 50 seconds -> 45 seconds

**Clown College**

* Cooldown: 76.5 seconds -> 45 seconds

**Empyrean Promise**

* Cooldown: 34 seconds -> 20 seconds

**Get Jinxed**

* Cooldown: 80 seconds -> 45 seconds

**Growth Spurt**

* Cooldown: 76.5 seconds -> 45 seconds

**Laser Heal**

* Note: Augment doesn't actually exist, likely just a script ran over existing cooldowns to adjust them.
* Cooldown: 59.5 seconds -> 45 seconds

**Poltergeist**

* Cooldown: 68 seconds -> 30 seconds

**Surge Field**

* Cooldown: 102 seconds -> 60 seconds

**Totentanz**

* Cooldown: 120 seconds -> 70 seconds

**You Spin Me Right Round**

* Cooldown: 10 seconds -> 6 seconds

### Champions

**Zoe**

* P AP Ratio: 20% -> 40%
* W Total Base Damage: 15/25/35/45/55 -> 20/35/50/65/80

## Arena

### Augments

**Growth Spurt**

* Cooldown: 76.5 seconds -> 45 seconds

**Surge Field**

* Cooldown: 102 seconds -> 60 seconds

## Swiftplay

### Items

**Redemption**

* Now correctly shows the HP it grants on the tooltip.

## Extra

* Mana Potion was readded but currently unused.
* All GP10 items were readded but are currently unused.