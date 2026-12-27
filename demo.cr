# Command-line demo for ARA 5290 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5290"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5290.summary(lang)
puts Ara5290.privacy_note(lang)
puts
puts "== Ideas =="
Ara5290::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5290.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5290.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5290.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5290::Task.new("venue", true), Ara5290::Task.new("cake")]
guests = [Ara5290::Guest.new("Ana", 1, true), Ara5290::Guest.new("Bob", 1)]
moments = [Ara5290::Moment.new("19:00", "arrival"), Ara5290::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5290.tasks_done(tasks)}/#{tasks.size} (#{Ara5290.progress(Ara5290.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5290.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5290.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5290.budget_share(195.5, guests.size)}"
puts Ara5290.retrospective(moments, lang)
puts Ara5290.welcome("Allyson", lang)
