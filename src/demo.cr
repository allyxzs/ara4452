# Command-line demo for ARA 4452 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4452"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4452.summary(lang)
puts Ara4452.privacy_note(lang)
puts
puts "== Ideas =="
Ara4452::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4452.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4452.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4452.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4452::Task.new("venue", true), Ara4452::Task.new("cake")]
guests = [Ara4452::Guest.new("Ana", 1, true), Ara4452::Guest.new("Bob", 1)]
moments = [Ara4452::Moment.new("19:00", "arrival"), Ara4452::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4452.tasks_done(tasks)}/#{tasks.size} (#{Ara4452.progress(Ara4452.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4452.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4452.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4452.budget_share(195.5, guests.size)}"
puts Ara4452.retrospective(moments, lang)
puts Ara4452.welcome("Allyson", lang)
