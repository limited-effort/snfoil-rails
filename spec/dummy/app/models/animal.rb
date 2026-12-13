# frozen_string_literal: true

class Animal < ApplicationRecord
  UNDELETABLE_NAME = 'Undeletable'

  belongs_to :person, optional: true

  validates :name, presence: true

  before_destroy :prevent_undeletable_destroy

  private

  def prevent_undeletable_destroy
    return unless name == UNDELETABLE_NAME

    errors.add(:base, 'cannot be deleted')
    throw :abort
  end
end
