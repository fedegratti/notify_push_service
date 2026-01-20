# frozen_string_literal: true

require 'rails_helper'
RSpec.describe Notification do
  let(:valid_attributes) do
    {
      phone_number: Faker::PhoneNumber.cell_phone_in_e164,
      title: Faker::Lorem.sentence,
      content: Faker::Lorem.paragraph
    }
  end

  describe 'validations' do
    context 'with valid attributes' do
      it 'is valid' do
        notification = described_class.new(valid_attributes)

        expect(notification).to be_valid
      end
    end

    context 'phone number validatons' do
      it 'is invalid without a phone number' do
        notification = described_class.new(valid_attributes.except(:phone_number))

        expect(notification).not_to be_valid
      end

      it 'is invalid with wrong phone number format' do
        notification = described_class.new(valid_attributes.merge(phone_number: 'wrong number'))

        expect(notification).not_to be_valid
        expect(notification.errors[:phone_number]).to include('must be in E.164 format')
      end
    end
  end
end
