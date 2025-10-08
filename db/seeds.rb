# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Starting seeds..."

# Create Sections (Разделы сайта)
puts "Creating sections..."
sections_data = [
  { key: 'materials', name: 'Материалы' },
  { key: 'experiments', name: 'Эксперименты' },
  { key: 'community', name: 'Сообщество' },
  { key: 'guides', name: 'Гайды' },
  { key: 'articles', name: 'Статьи' },
  { key: 'projects', name: 'Проекты' },
  { key: 'instructions', name: 'Инструкции' }
]

sections_data.each do |section_data|
  Section.find_or_create_by!(key: section_data[:key]) do |section|
    section.name = section_data[:name]
  end
end

# Create Users
puts "Creating users..."
admin = User.find_or_create_by!(email: 'admin@layer0.com') do |user|
  user.username = 'admin'
  user.role = 'admin'
end

moderator = User.find_or_create_by!(email: 'moderator@layer0.com') do |user|
  user.username = 'moderator'
  user.role = 'moderator'
end

regular_user = User.find_or_create_by!(email: 'user@layer0.com') do |user|
  user.username = 'user'
  user.role = 'user'
end

# Create Forum Categories
puts "Creating forum categories..."
forum_categories = [
  { name: 'Общие вопросы', slug: 'general', description: 'Общие вопросы об аддитивных технологиях' },
  { name: 'Материалы', slug: 'materials-forum', description: 'Обсуждение материалов для 3D печати' },
  { name: 'Оборудование', slug: 'equipment', description: 'Принтеры, сканеры и другое оборудование' },
  { name: 'Проекты', slug: 'projects-forum', description: 'Делимся своими проектами' }
]

forum_categories.each do |category_data|
  ForumCategory.find_or_create_by!(slug: category_data[:slug]) do |category|
    category.name = category_data[:name]
    category.description = category_data[:description]
  end
end

# Create Tags
puts "Creating tags..."
tags_data = [
  'FDM', 'SLA', 'SLS', 'PLA', 'ABS', 'PETG', 'Resin',
  '3D-печать', 'Моделирование', 'Пост-обработка', 'Дизайн',
  'Промышленность', 'Медицина', 'Архитектура', 'Образование'
]

tags_data.each do |tag_name|
  slug = tag_name.parameterize
  Tag.find_or_create_by!(slug: slug) do |tag|
    tag.name = tag_name
  end
end

# Create sample content
puts "Creating sample content..."
materials_section = Section.find_by(key: 'materials')
experiments_section = Section.find_by(key: 'experiments')

# Sample article about materials
ContentItem.find_or_create_by!(slug: 'introduction-to-pla') do |item|
  item.section = materials_section
  item.author = admin
  item.title = 'Введение в PLA пластик'
  item.summary = 'Полное руководство по использованию PLA пластика в 3D печати'
  item.body_json = {
    content: [
      { type: 'paragraph', text: 'PLA (полилактид) - один из самых популярных материалов для 3D печати.' },
      { type: 'heading', text: 'Преимущества PLA' },
      { type: 'list', items: ['Экологичность', 'Простота использования', 'Хорошая адгезия слоев'] }
    ]
  }
  item.status = 'published'
  item.published_at = Time.current
end

# Sample experiment
ContentItem.find_or_create_by!(slug: 'temperature-testing') do |item|
  item.section = experiments_section
  item.author = moderator
  item.title = 'Тестирование температур печати'
  item.summary = 'Эксперимент по определению оптимальной температуры для PLA'
  item.body_json = {
    content: [
      { type: 'paragraph', text: 'В этом эксперименте мы протестировали различные температуры.' }
    ]
  }
  item.status = 'published'
  item.published_at = Time.current
end

# Create sample forum topics
puts "Creating sample forum topics..."
general_category = ForumCategory.find_by(slug: 'general')

ForumTopic.find_or_create_by!(slug: 'welcome-to-layer0') do |topic|
  topic.category = general_category
  topic.author = admin
  topic.title = 'Добро пожаловать в Layer0!'
end

puts "✅ Seeds completed successfully!"
puts "Created:"
puts "  - #{Section.count} sections"
puts "  - #{User.count} users"
puts "  - #{ForumCategory.count} forum categories"
puts "  - #{Tag.count} tags"
puts "  - #{ContentItem.count} content items"
puts "  - #{ForumTopic.count} forum topics"
