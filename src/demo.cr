# Command-line demo for ARA 5524 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5524"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5524.summary(lang)
puts Ara5524.privacy_note(lang)
puts
puts "== Ideas =="
Ara5524::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5524.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5524.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5524.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5524::Task.new("venue", true), Ara5524::Task.new("cake")]
guests = [Ara5524::Guest.new("Ana", 1, true), Ara5524::Guest.new("Bob", 1)]
moments = [Ara5524::Moment.new("19:00", "arrival"), Ara5524::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5524.tasks_done(tasks)}/#{tasks.size} (#{Ara5524.progress(Ara5524.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5524.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5524.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5524.budget_share(195.5, guests.size)}"
puts Ara5524.retrospective(moments, lang)
puts Ara5524.welcome("Allyson", lang)
