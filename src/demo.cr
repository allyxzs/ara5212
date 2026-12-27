# Command-line demo for ARA 5212 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5212"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5212.summary(lang)
puts Ara5212.privacy_note(lang)
puts
puts "== Ideas =="
Ara5212::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5212.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5212.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5212.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5212::Task.new("venue", true), Ara5212::Task.new("cake")]
guests = [Ara5212::Guest.new("Ana", 1, true), Ara5212::Guest.new("Bob", 1)]
moments = [Ara5212::Moment.new("19:00", "arrival"), Ara5212::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5212.tasks_done(tasks)}/#{tasks.size} (#{Ara5212.progress(Ara5212.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5212.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5212.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5212.budget_share(195.5, guests.size)}"
puts Ara5212.retrospective(moments, lang)
puts Ara5212.welcome("Allyson", lang)
