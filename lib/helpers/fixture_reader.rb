# frozen_string_literal: true

class FixtureReader
  def read(file_name)
    File.read("./fixtures/parser_fixture/#{file_name}")
  end
end
