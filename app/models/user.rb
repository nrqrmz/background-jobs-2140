class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :chats, dependent: :destroy

  after_commit :async_update, on: [:create, :update] # adding a callback for our background job

  private

  def async_update
    UpdateUserJob.perform_later(self) # the user of this instance
  end
end
