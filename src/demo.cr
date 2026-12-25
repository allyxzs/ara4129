# Command-line demo for ARA 4129 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4129"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4129.summary(lang)
puts Ara4129.privacy_note(lang)
puts
puts "== Ideas =="
Ara4129::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4129.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4129.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4129.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4129::Task.new("venue", true), Ara4129::Task.new("cake")]
guests = [Ara4129::Guest.new("Ana", 1, true), Ara4129::Guest.new("Bob", 1)]
moments = [Ara4129::Moment.new("19:00", "arrival"), Ara4129::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4129.tasks_done(tasks)}/#{tasks.size} (#{Ara4129.progress(Ara4129.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4129.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4129.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4129.budget_share(195.5, guests.size)}"
puts Ara4129.retrospective(moments, lang)
puts Ara4129.welcome("Allyson", lang)
