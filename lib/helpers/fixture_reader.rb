# frozen_string_literal: true

class FixtureReader
  def read(folder,file_name)

    File.read("./fixtures/#{folder}/#{file_name}")

  end
end
