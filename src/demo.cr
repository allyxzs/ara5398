# Command-line demo for ARA 5398 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5398"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5398.summary(lang)
puts Ara5398.privacy_note(lang)
puts
puts "== Ideas =="
Ara5398::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5398.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5398.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5398.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5398::Task.new("venue", true), Ara5398::Task.new("cake")]
guests = [Ara5398::Guest.new("Ana", 1, true), Ara5398::Guest.new("Bob", 1)]
moments = [Ara5398::Moment.new("19:00", "arrival"), Ara5398::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5398.tasks_done(tasks)}/#{tasks.size} (#{Ara5398.progress(Ara5398.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5398.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5398.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5398.budget_share(195.5, guests.size)}"
puts Ara5398.retrospective(moments, lang)
puts Ara5398.welcome("Allyson", lang)
