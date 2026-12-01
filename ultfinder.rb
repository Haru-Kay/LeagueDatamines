require 'json'

champs = {}
noult = []
ults = []

class LevelUpElement
  def initialize(element)
    @type = element["type"]
    @typeIndex = element["typeIndex"]
    @name = element["nameOverride"] || @type
    @mult = element["multiplier"] || 1
    @style = element["Style"]
    @values = []
  end

  attr_reader :name
  attr_reader :type
  attr_reader :typeIndex
  attr_accessor :values

  def value(level)
    v = @values[level] * @mult
    v = v.round(2)
    v = v.to_i if v.round(0) == v
    v = "#{v}%" if @style == 1
    return v
  end
end

Dir.each_child("champions") { |champ|
  ult = nil
  # File.open("champions/#{champ}/AbilityObject.json", 'rb') { |f|
  #   abils = JSON.parse(f.read)
  #   abils.each { |key, value|
  #     next unless value["mType"] == 2
  #     champs[champ][:root] = value["mRootSpell"]
  #     value["mChildSpells"]&.each { |spell|
  #       champs[champ][:children].push(spell)
  #     }
  #   }

  # }

  name = ""
  File.open("champions/#{champ}/BaseStats.json", 'rb') { |f| 
    stats = JSON.parse(f.read).filter { |k, v| k.end_with?("Root") }.values[0]
    ult = stats["spells"][3].downcase
    name = stats["name"]
  }

  champs[name] = []

  File.open("champions/#{champ}/Spells.json", 'rb') { |f| 
    spells = JSON.parse(f.read).transform_keys { |k| k.downcase }
    spell = spells[ult]
    
    lists = spell["mSpell"]["mClientData"]["mTooltipData"]["mLists"]["LevelUp"]
    levels = lists["levelCount"]
    attrs = lists["Elements"]
    if !lists || !attrs || !levels
      champs[name].push "No gains when leveling ultimate."
      break
    end
    dataValues = spell["mSpell"]["DataValues"]&.map { |dv| [dv["name"], dv["values"]] }.to_h || {}

    elements = attrs.map { |e| LevelUpElement.new(e) }
    elements.each { |e|
      value = []
      if e.type == "Cooldown"
        value = spell["mSpell"]["Cooldown"]["values"]
        value ||= spell["mSpell"]["cooldownTime"]
      elsif e.type == "Cost" || e.type == "BaseCost"
        value = spell["mSpell"]["manaValues"]["values"]
        value ||= spell["mSpell"]["mana"]
      elsif e.type == "CastRange"
        value = spell["mSpell"]["castRangeValues"]["values"]
        value ||= spell["mSpell"]["castRange"]
      elsif e.type == "Effect%dAmount"
        value = spell["mSpell"]["mEffectAmount"][e.typeIndex - 1]["value"]
      else
        value = dataValues[e.type]
      end
      e.values = value
    }


    elements.each { |e|
      upgrade =  levels < 6 ? e.value(levels + 1) : "????"
      champs[name].push "Rank #{levels + 1} #{e.name}: #{e.value(levels)} -> #{upgrade}"
    }
    
  }
}

out = ""
champs.sort_by { |a, b| a }.to_h.each { |name, levels|
  out += "**#{name}**\n\n"
  levels.each { |rankup|
    out += "* " + rankup + "\n"
  }
  out += "\n"
}

File.open("rankups.md", "wb") { |f| f.write(out) } 