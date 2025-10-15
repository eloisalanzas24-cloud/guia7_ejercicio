class Estudiante < ApplicationRecord
    validates :nombres, :apellidos, :carrera, :carnet, presence: true
  validates :carnet, uniqueness: true
end
