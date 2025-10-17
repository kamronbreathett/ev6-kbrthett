# frozen_string_literal: true

# == Schema Information
#
# Table name: blog_posts
#
#  id         :bigint           not null, primary key
#  body       :text
#  title      :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :bigint
#
# Indexes
#
#  index_blog_posts_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
require 'rails_helper'

RSpec.describe BlogPost, type: :model do
  it { is_expected.to belong_to(:author) }

  it 'validates presence of title' do
    post = build(:blog_post, title: '')
    expect(post).not_to be_valid
    expect(post.errors[:title]).to be_present
  end

  it 'cannot exist without a user (belongs_to presence)' do
    post = build(:blog_post, author: nil)
    expect(post).not_to be_valid
    expect(post.errors[:author]).to be_present
  end
end
