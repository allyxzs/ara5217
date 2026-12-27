# Command-line demo for ARA 5217 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5217"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5217.summary(lang)
puts Ara5217.privacy_note(lang)
puts
puts "== Ideas =="
Ara5217::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5217.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5217.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5217.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5217::Task.new("venue", true), Ara5217::Task.new("cake")]
guests = [Ara5217::Guest.new("Ana", 1, true), Ara5217::Guest.new("Bob", 1)]
moments = [Ara5217::Moment.new("19:00", "arrival"), Ara5217::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5217.tasks_done(tasks)}/#{tasks.size} (#{Ara5217.progress(Ara5217.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5217.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5217.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5217.budget_share(195.5, guests.size)}"
puts Ara5217.retrospective(moments, lang)
puts Ara5217.welcome("Allyson", lang)
