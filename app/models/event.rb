class Event < ApplicationRecord
  # タイトル、開始日、終了日を必須にする
  validates :title, :start_time, :end_time, presence: true

  # タイトルは最大20文字まで
  validates :title, length: { maximum: 20 }

  # メモは最大500文字まで（メモがあれば）
  validates :memo, length: { maximum: 500 }, allow_blank: true

  # 終了日は開始日以降
  validate :end_time_after_start_time

  private

  def end_time_after_start_time
    return if end_time.blank? || start_time.blank?

    if end_time < start_time
      errors.add(:end_time, "は開始日以降でなければなりません")
    end
  end
end