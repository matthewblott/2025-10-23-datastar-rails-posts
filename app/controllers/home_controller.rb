require 'datastar'

class HomeController < ApplicationController
  before_action :set_datastar, only: %i[foo bar baz fubar] 

  def foo
    @datastar.patch_elements %(<div id="hal">I’m sorry, Dave. I’m afraid I can’t do that.</div>) 
  end

  def bar
    @datastar.patch_elements(
      render_to_string(partial: "home/bar", locals: {})
    )
  end

  def baz
    @datastar.stream do |sse|
      sse.patch_elements %(<div id="baz">I’m sorry, Dave. I’m afraid I can’t do that.</div>)
      sleep 1
      sse.patch_elements %(<div id="baz">Waiting for an order...</div>)
    end

  end

  def fubar
    @datastar.stream do |sse|
      sse.patch_signals(response: '', answer: 'bread')
    end
  end

  private

  def set_datastar
    @datastar = Datastar.new(
      request: request,
      response: response,
      view_context: view_context)
  end

end
