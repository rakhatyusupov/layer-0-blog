class Section < ApplicationRecord
  # Associations
  has_many :content_items, dependent: :destroy
  
  # Validations
  validates :key, presence: true, uniqueness: true
  validates :name, presence: true
  
  # Class methods для основных разделов
  def self.materials
    find_or_create_by(key: 'materials') do |section|
      section.name = 'Материалы'
    end
  end
  
  def self.experiments
    find_or_create_by(key: 'experiments') do |section|
      section.name = 'Эксперименты'
    end
  end
  
  def self.community
    find_or_create_by(key: 'community') do |section|
      section.name = 'Сообщество'
    end
  end
  
  def self.guides
    find_or_create_by(key: 'guides') do |section|
      section.name = 'Гайды'
    end
  end
  
  def self.articles
    find_or_create_by(key: 'articles') do |section|
      section.name = 'Статьи'
    end
  end
  
  def self.projects
    find_or_create_by(key: 'projects') do |section|
      section.name = 'Проекты'
    end
  end
  
  def self.instructions
    find_or_create_by(key: 'instructions') do |section|
      section.name = 'Инструкции'
    end
  end
end
