# Command-line demo for ARA 5521 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5521"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5521.summary(lang)
puts Ara5521.privacy_note(lang)
puts
puts "== Ideas =="
Ara5521::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5521.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5521.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5521.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5521::Task.new("venue", true), Ara5521::Task.new("cake")]
guests = [Ara5521::Guest.new("Ana", 1, true), Ara5521::Guest.new("Bob", 1)]
moments = [Ara5521::Moment.new("19:00", "arrival"), Ara5521::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5521.tasks_done(tasks)}/#{tasks.size} (#{Ara5521.progress(Ara5521.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5521.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5521.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5521.budget_share(195.5, guests.size)}"
puts Ara5521.retrospective(moments, lang)
puts Ara5521.welcome("Allyson", lang)
