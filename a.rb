require 'json'
require 'fileutils'
require 'hashie'
require 'digest/xxhash'
require 'concurrent-ruby'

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

def runlang(str, questData)
    count = questData["questDesc"].length
    for i in 0...count
        puts (str.downcase + i.to_s).inspect + " => " + $lang.fetch(str.downcase + i.to_s, str + i.to_s).inspect
    end
end

pool = Concurrent::FixedThreadPool.new(7)
File.open("lang/stringtable.json", 'rb') { |f| 
    text2 = ""
    $lang = JSON.parse(f.read())
    $lang.each { |k, v|
        pool.post {
            begin
                text = v
                while text[/@(.*?)@/] || text[/\{\{(.*?)\}\}/]
                    matchData = text.match(/@(.*?)@/)
                    matchData ||= text.match(/\{\{(.*?)\}\}/)
                    next if !matchData
                    var = matchData[1]&.strip
                    text = matchData.post_match
                    if !var.include?(" ")
                        var = var.split(":")[1] if var.include?(":")
                        var = var.split("*")[0] if var.include?("*")
                        var = var.split(".")[0] if var.include?(".")
                    
                        if !$manualHash.value?(var)
                            if var.include?(".")
                                puts var
                                puts "what the hell"
                                exit
                            end
                            h = fnv(var.downcase)
                            $manualHash.store(h, var) unless $manualHash.key?(h)
                        end
                    end
                end
            rescue
                e = $!
                btrace = ""
                if e.backtrace
                    maxlength = 1
                    e.backtrace[0, maxlength].each { |i| btrace += "#{i}\n" }
                end
                puts e.message
                puts btrace
                puts k.inspect
                puts text.inspect
                puts matchData.inspect
                puts $~.inspect
                exit
            end
        }
    }
}

pool.shutdown
puts "Waiting for pool..."
pool.wait_for_termination

File.open("lang/manualhash.txt", 'wb') { |f| 
    $manualHash.sort_by { |k, v| v }.to_h.each { |k, v| f.write(k + " " + v + "\n") }
}

# File.open("bins/data/items.ltk.bin", 'rb') { |f|
#     prop = f.read(8).unpack("A4V4")

#     depCount = f.read(4).unpack("L<4")[0]
#     deps = []
#     depCount.times { |i|
#         len = f.read(2).unpack("L<2")
#         deps.push(f.read(len).unpack("A").force_encoding("UTF-8"))
#     }
    
#     objCount = f.read(4).unpack("L<4")[0]

#     objCount.times { |i|
#         size = f.read(4).unpack("L<4")
#         p size
#         path = f.read(4).unpack("L<4")
#         p size
#         size = f.read(4).unpack("L<4")
#         p size
#         break
#     }
# }