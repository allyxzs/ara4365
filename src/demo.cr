# Command-line demo for ARA 4365 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4365"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4365.summary(lang)
puts Ara4365.privacy_note(lang)
puts
puts "== Ideas =="
Ara4365::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4365.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4365.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4365.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4365::Task.new("venue", true), Ara4365::Task.new("cake")]
guests = [Ara4365::Guest.new("Ana", 1, true), Ara4365::Guest.new("Bob", 1)]
moments = [Ara4365::Moment.new("19:00", "arrival"), Ara4365::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4365.tasks_done(tasks)}/#{tasks.size} (#{Ara4365.progress(Ara4365.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4365.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4365.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4365.budget_share(195.5, guests.size)}"
puts Ara4365.retrospective(moments, lang)
puts Ara4365.welcome("Allyson", lang)
