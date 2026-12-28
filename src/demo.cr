# Command-line demo for ARA 5641 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5641"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5641.summary(lang)
puts Ara5641.privacy_note(lang)
puts
puts "== Ideas =="
Ara5641::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5641.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5641.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5641.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5641::Task.new("venue", true), Ara5641::Task.new("cake")]
guests = [Ara5641::Guest.new("Ana", 1, true), Ara5641::Guest.new("Bob", 1)]
moments = [Ara5641::Moment.new("19:00", "arrival"), Ara5641::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5641.tasks_done(tasks)}/#{tasks.size} (#{Ara5641.progress(Ara5641.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5641.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5641.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5641.budget_share(195.5, guests.size)}"
puts Ara5641.retrospective(moments, lang)
puts Ara5641.welcome("Allyson", lang)
