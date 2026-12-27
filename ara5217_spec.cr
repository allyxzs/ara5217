require "spec"
require "../src/ara5217"

describe Ara5217 do
  it "identifies itself in three languages" do
    Ara5217.summary("en").should contain("ARA 5217")
    Ara5217.summary("pt").should contain("ARA 5217")
    Ara5217.summary("es").should contain("ARA 5217")
  end

  it "has ideas in EN, PT and ES" do
    Ara5217::IDEAS.size.should eq(4)
    Ara5217::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5217.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5217::Task.new("a", true), Ara5217::Task.new("b")]
    Ara5217.tasks_done(tasks).should eq(1)
    guests = [Ara5217::Guest.new("Ana", 1, true), Ara5217::Guest.new("Bob", 2)]
    Ara5217.confirmed_count(guests).should eq(1)
    Ara5217.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5217.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5217::Moment.new("20:00", "toast"), Ara5217::Moment.new("19:00", "arrival")]
    Ara5217.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5217.search_ideas("", "en").size.should eq(4)
    Ara5217.privacy_note("en").should contain("device")
    Ara5217.privacy_note("pt").should contain("aparelho")
    Ara5217.privacy_note("es").should contain("dispositivo")
  end
end
