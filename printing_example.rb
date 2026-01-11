require 'bundler'
require 'socket'
Bundler.require

class Printer
  PRINTER_IP = '192.168.7.230'
  PRINTER_PORT = 9100
  CHARS_PER_LINE = 48  # Standard thermal printer width

  # Wrap text to fit printer width
  def self.wrap_text(text, width = CHARS_PER_LINE)
    words = text.split(' ')
    lines = []
    current_line = ''

    words.each do |word|
      if current_line.empty?
        current_line = word
      elsif (current_line.length + word.length + 1) <= width
        current_line += ' ' + word
      else
        lines << current_line
        current_line = word
      end
    end

    lines << current_line unless current_line.empty?
    lines.join("\r\n")
  end

  def self.print_message(sender, message)
    printer = Escpos::Printer.new

    # Header
    printer << "\r\n"
    printer << Escpos::Helpers.center(Escpos::Helpers.bold("TELEGRAM\r\n"))
    printer << "\r\n"
    printer << "================================================\r\n"
    printer << "\r\n"

    # From line
    printer << Escpos::Helpers.bold("FROM: ")
    printer << "#{sender}\r\n"
    printer << "\r\n"

    # Date/Time
    printer << "DATE: #{Time.now.strftime('%B %d, %Y at %I:%M %p')}\r\n"
    printer << "\r\n"
    printer << "================================================\r\n"
    printer << "\r\n"
    printer << "\r\n"

    # Message content with word wrapping
    wrapped_message = wrap_text(message)
    printer << "#{wrapped_message}\r\n"
    printer << "\r\n"
    printer << "\r\n"

    # Footer
    printer << Escpos.sequence(Escpos::FEED_3_LINES)
    printer << Escpos.sequence(Escpos::FEED_3_LINES)
    printer << Escpos.sequence(Escpos::PAPER_FULL_CUT)

    send_to_printer(printer)
  end

  private

  def self.send_to_printer(printer)
    socket = TCPSocket.new(PRINTER_IP, PRINTER_PORT)
    socket.write(printer.to_escpos)
    socket.close
  rescue => e
    puts "Error sending to printer: #{e.message}"
    raise
  end
end
