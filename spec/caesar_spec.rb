# frozen_string_literal: true

require_relative '../lib/caesar'

describe CaesarCipher do
  describe '#get_shift' do
    before do
      allow(CaesarCipher).to receive(:puts)
    end

    context 'when shift < 26' do
      before do
        allow(CaesarCipher).to receive(:gets).and_return('5')
      end

      it 'returns the entered number (5)' do
        expect(CaesarCipher.get_shift).to be(5)
      end
    end

    context 'when shift > 26' do
      before do
        allow(CaesarCipher).to receive(:gets).and_return('35')
      end

      it 'returns a corresponding number between 1 and 26 (9)' do
        expect(CaesarCipher.get_shift).to be(9)
      end
    end

    context 'when shift is negative' do
      before do
        allow(CaesarCipher).to receive(:gets).and_return('-7')
      end

      it 'returns a corresponding number between 1 and 26 (19)' do
        expect(CaesarCipher.get_shift).to be(19)
      end
    end
  end

  describe '#decode?' do
    before do
      allow(CaesarCipher).to receive(:puts)
    end

    context 'when user enters "decode"' do
      before do
        allow(CaesarCipher).to receive(:gets).and_return('decode')
      end

      it 'returns true' do
        expect(CaesarCipher).to be_decode
      end
    end

    context 'when user enters anything else' do
      before do
        allow(CaesarCipher).to receive(:gets).and_return('anything else')
      end

      it 'returns false' do
        expect(CaesarCipher).not_to be_decode
      end
    end
  end
end
