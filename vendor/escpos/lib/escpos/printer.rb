require "base64"

module Escpos
  class Printer

    attr_reader :data

    def initialize
      # ensure only supported sequences are generated
      @data = "".b
      @data << Escpos.sequence(HW_INIT)
    end

    def write(data)
      escpos_data = data.respond_to?(:to_escpos) ? data.to_escpos : data
      @data << escpos_data.b
    end
    alias :<< :write

    def partial_cut!
      @data << Escpos.sequence(PAPER_PARTIAL_CUT)
    end

    def cut!
      @data << Escpos.sequence(PAPER_FULL_CUT)
    end

    def save(path)
      File.open(path, "wb") do |f|
        f.print to_escpos
      end
    end

    def to_escpos
      @data
    end

    def to_base64
      Base64.strict_encode64 @data
    end

  end
end
