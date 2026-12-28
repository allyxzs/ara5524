require "spec"
require "../src/ara5524"

describe Ara5524 do
  it "identifies itself in three languages" do
    Ara5524.summary("en").should contain("ARA 5524")
    Ara5524.summary("pt").should contain("ARA 5524")
    Ara5524.summary("es").should contain("ARA 5524")
  end

  it "has ideas in EN, PT and ES" do
    Ara5524::IDEAS.size.should eq(4)
    Ara5524::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5524.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5524::Task.new("a", true), Ara5524::Task.new("b")]
    Ara5524.tasks_done(tasks).should eq(1)
    guests = [Ara5524::Guest.new("Ana", 1, true), Ara5524::Guest.new("Bob", 2)]
    Ara5524.confirmed_count(guests).should eq(1)
    Ara5524.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5524.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5524::Moment.new("20:00", "toast"), Ara5524::Moment.new("19:00", "arrival")]
    Ara5524.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5524.search_ideas("", "en").size.should eq(4)
    Ara5524.privacy_note("en").should contain("device")
    Ara5524.privacy_note("pt").should contain("aparelho")
    Ara5524.privacy_note("es").should contain("dispositivo")
  end
end
