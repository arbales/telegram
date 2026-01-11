require 'bundler'
Bundler.require
require_relative 'printing_example'

class App < Roda
  plugin :render, engine: 'haml', escape: false
  plugin :public, root: 'assets'
  plugin :assets, css: 'app.scss', css_dir: '', path: 'assets/css', css_opts: {style: :expanded, syntax: :scss}

  route do |r|
    r.on 'fax' do
      r.public
      r.assets

      r.is do
        r.get do
          view('index')
        end
      end

      r.post 'send' do
        sender = r.params['sender']
        message = r.params['message']

        if sender && !sender.strip.empty? && message && !message.strip.empty?
          begin
            Printer.print_message(sender, message)
            view('success')
          rescue => e
            @error = "Failed to print: #{e.message}"
            view('index')
          end
        else
          @error = "Please fill in both sender and message fields."
          view('index')
        end
      end
    end
  end
end
