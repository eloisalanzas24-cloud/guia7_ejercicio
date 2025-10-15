require 'rails_helper'

RSpec.describe Estudiante, type: :model do
  require 'rails_helper'

RSpec.describe Estudiante, type: :model do
  subject { described_class.new(nombres: "Juan", apellidos: "Pérez", carrera: "Sistemas", carnet: "12345") }

  it "es válido con todos los campos" do
    expect(subject).to be_valid
  end

  it "no es válido sin nombres" do
    subject.nombres = nil
    expect(subject).not_to be_valid
  end

  it "no es válido sin apellidos" do
    subject.apellidos = nil
    expect(subject).not_to be_valid
  end

  it "no es válido sin carrera" do
    subject.carrera = nil
    expect(subject).not_to be_valid
  end

  it "no es válido sin carnet" do
    subject.carnet = nil
    expect(subject).not_to be_valid
  end

  it "no permite carnet duplicado" do
    described_class.create!(nombres: "Ana", apellidos: "Gomez", carrera: "Medicina", carnet: "12345")
    expect(subject).not_to be_valid
  end
end

 # pending "add some examples to (or delete) #{__FILE__}"
end
