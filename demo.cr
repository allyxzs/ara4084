# Command-line demo for ARA 4084 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4084"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4084.summary(lang)
puts Ara4084.privacy_note(lang)
puts
puts "== Ideas =="
Ara4084::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4084.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4084.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4084.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4084::Task.new("venue", true), Ara4084::Task.new("cake")]
guests = [Ara4084::Guest.new("Ana", 1, true), Ara4084::Guest.new("Bob", 1)]
moments = [Ara4084::Moment.new("19:00", "arrival"), Ara4084::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4084.tasks_done(tasks)}/#{tasks.size} (#{Ara4084.progress(Ara4084.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4084.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4084.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4084.budget_share(195.5, guests.size)}"
puts Ara4084.retrospective(moments, lang)
puts Ara4084.welcome("Allyson", lang)
