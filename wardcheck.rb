require 'json'
require 'digest/xxhash'
=begin
wadtools e --overwrite -i "D:/Games/Riot Games/League of Legends (PBE)/Game/DATA/FINAL/Maps/Shipping/Map12.wad.client" -o "D:/league/Wards" -x "characters/sightward/skins/.*?\.bin\"
wadtools ls -i "D:/Games/Riot Games/League of Legends (PBE)/Game/DATA/FINAL/Maps/Shipping/Map12.wad.client" -F json > files.json -x "data/characters/sightward/.*?"
=end

$manualHash = {}
txt = ""
File.open("lang/manualhash.txt", 'rb') { |f| 
    f.read.split("\n").each { |f|
        obf, name = f.split(" ")
        $manualHash.store(obf, name)
    }
}

def xxh3(s)
    return s if s.to_i(16).to_s(16) == s
    digest = Digest::XXH3_64bits.hexdigest(s)
    hashInt = digest.to_i(16)

    hashMask = (1 << 38) - 1

    return (hashInt & hashMask).to_s(16)
end

def fnv(item, size: 32)
    offset_basis = 0x811c9dc5
    prime = 16777619

    hash = offset_basis
    item.to_s.each_byte { |byte|
        hash ^= byte
        hash *= prime
        hash &= 4294967295
    }
    
    return hash.to_s(16)
end

class LangHashWrapper
    attr_reader :hash
    def initialize(hash)
        @hash = hash
    end

    def fetch(*args)
        key = args[0]
        if key
            while key.start_with?("{") && key.end_with?("}")
                key = key[1..key.length - 1]
            end
            if key.start_with?("0x")
                key = key[2..]
            else
                key = xxh3(key)
            end
        end
        ret = $manualHash.dig(key)
        return ret if !ret.nil?
        return @hash.fetch(key, *args[1..])
    end

    def dig(key)
        @hash.dig(xxh3(key))
    end

    def [](key)
        self.dig(key)
    end

    def method_missing(method, *args, &block)
        if @hash.respond_to?(method)
            @hash.send(method, *args, &block)
        else
            super
        end
    end

    def respond_to_missing?(method, include_private = false)
        @hash.respond_to?(method) || super
    end
end

$lang = nil
File.open("lang/stringtable.json", 'rb') { |f| $lang = LangHashWrapper.new(JSON.parse(f.read())) }

dir = 'D:\league\Wards\json'
miscKeys = [
  #"SightWard_Death", 
  "SightWard_Idle", 
  "SightWard_Spawn", 
  "Sightward_Spawn_02", 
  "Sightward_Idle_02", 
  "SightWard_Death_1", 
  "Sightward_Death_02", 
  "Sightward_Hit_01", 
  "Sightward_Ambient_01", 
]

out = []
Dir.each_child(dir) { |filename|
  next if !filename.start_with?("skin")
  wardID = filename.split("skin")[1].split(".")[0]
  wardname = $lang.fetch("game_character_skin_displayname_sightward_#{wardID}", filename)

  File.open (dir + "/" + filename) { |f|
    json = JSON.parse(f.read)["objects"]
    resolver = json.find { |k, v| v["~class"] == "ResourceResolver" }[1]&.fetch("resourceMap")
    hasPath = false
    #hasPath = true if (resolver.keys - miscKeys).length > 1
    #hasPath = true if miscKeys.any? { |k| resolver[k] != "0x00000000" }
    
    out.push([wardID.to_i, wardname]) if hasPath
  }
}

puts JSON.pretty_generate(out.sort_by { |a| a[0] }.map { |a| "#{a[0]} :: #{a[1]}" })